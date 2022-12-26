From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/jitsi: support JWT auth
Date: Mon, 26 Dec 2022 23:54:33 +0000
Message-ID: <207886.patch.abb29a2c8005@nixpkgs.nixlore.dev>
In-Reply-To: <207886@nixpkgs.nixlore.dev>
References: <207886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207886/commits/abb29a2c8005c3dd26ba2a308032de2cef62197b
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- jicofo: bump to 1.0-968
- prosody: bump to 0.12.2
- jitsi-videobridge: bump to 2.2-63-g252d14bc
- jitsi-meet: bump to 1.0.6854
- jitsi-meet-prosody: replace with prosody
- update nixos tests
---
 nixos/modules/services/networking/jicofo.nix  |  13 +-
 nixos/modules/services/networking/prosody.nix |   2 +-
 .../modules/services/web-apps/jitsi-meet.nix  |   4 +-
 nixos/tests/jitsi-meet.nix                    | 136 ++++++++++++++++--
 pkgs/misc/jitsi-meet-prosody/default.nix      |  38 -----
 pkgs/misc/jitsi-meet-prosody/update.sh        |  12 --
 pkgs/servers/jicofo/default.nix               |   4 +-
 pkgs/servers/jitsi-videobridge/default.nix    |   4 +-
 pkgs/servers/web-apps/jitsi-meet/default.nix  |  25 +++-
 pkgs/servers/xmpp/prosody/default.nix         |  16 ++-
 pkgs/top-level/all-packages.nix               |   4 +-
 11 files changed, 171 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/misc/jitsi-meet-prosody/default.nix
 delete mode 100755 pkgs/misc/jitsi-meet-prosody/update.sh

diff --git a/nixos/modules/services/networking/jicofo.nix b/nixos/modules/services/networking/jicofo.nix
index 5e9788960736..01a7cfe7ed9b 100644
--- a/nixos/modules/services/networking/jicofo.nix
+++ b/nixos/modules/services/networking/jicofo.nix
@@ -93,6 +93,10 @@ in
         "-Dnet.java.sip.communicator.SC_HOME_DIR_LOCATION" = "/etc/jitsi";
         "-Dnet.java.sip.communicator.SC_HOME_DIR_NAME" = "jicofo";
         "-Djava.util.logging.config.file" = "/etc/jitsi/jicofo/logging.properties";
+        "-Dorg.jitsi.jicofo.XMPP_DOMAIN" = cfg.xmppHost;
+        "-Dorg.jitsi.jicofo.HOSTNAME" = if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain;
+        "-Dorg.jitsi.jicofo.FOCUS_USER_DOMAIN" = cfg.userDomain;
+        "-Dorg.jitsi.jicofo.FOCUS_USER_NAME" = cfg.userName;
       };
     in
     {
@@ -106,13 +110,8 @@ in
       environment.JAVA_SYS_PROPS = concatStringsSep " " (mapAttrsToList (k: v: "${k}=${toString v}") jicofoProps);
 
       script = ''
-        ${pkgs.jicofo}/bin/jicofo \
-          --host=${cfg.xmppHost} \
-          --domain=${if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain} \
-          --secret=$(cat ${cfg.componentPasswordFile}) \
-          --user_name=${cfg.userName} \
-          --user_domain=${cfg.userDomain} \
-          --user_password=$(cat ${cfg.userPasswordFile})
+        export JAVA_SYS_PROPS="$JAVA_SYS_PROPS -Dorg.jitsi.jicofo.FOCUS_USER_PASSWORD=$(cat ${cfg.userPasswordFile})"
+        exec ${pkgs.jicofo}/bin/jicofo --secret="$(cat ${cfg.componentPasswordFile})"
       '';
 
       serviceConfig = {
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 342638f93bae..0e0e6673f256 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -708,7 +708,7 @@ in
       };
 
       authentication = mkOption {
-        type = types.enum [ "internal_plain" "internal_hashed" "cyrus" "anonymous" ];
+        type = types.enum [ "internal_plain" "internal_hashed" "cyrus" "anonymous" "token" ];
         default = "internal_hashed";
         example = "internal_plain";
         description = lib.mdDoc "Authentication mechanism used for logins.";
diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 5b0934b2fb76..f32bc1cd770b 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -332,11 +332,11 @@ in
         locations."~ ^/([^/\\?&:'\"]+)$".tryFiles = "$uri @root_path";
         locations."^~ /xmpp-websocket" = {
           priority = 100;
-          proxyPass = "http://localhost:5280/xmpp-websocket";
+          proxyPass = "http://127.0.0.1:5280/xmpp-websocket$is_args$args";
           proxyWebsockets = true;
         };
         locations."=/http-bind" = {
-          proxyPass = "http://localhost:5280/http-bind";
+          proxyPass = "http://127.0.0.1:5280/http-bind$is_args$args";
           extraConfig = ''
             proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
             proxy_set_header Host $host;
diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index c39cd19e1f0a..122d0acfbe28 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -5,7 +5,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   };
 
   nodes = {
-    client = { nodes, pkgs, ... }: {
+    client = { config, pkgs, ... }: {
+      environment.systemPackages = [ pkgs.curl pkgs.websocat ];
     };
     server = { config, pkgs, ... }: {
       services.jitsi-meet = {
@@ -16,7 +17,56 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
       networking.firewall.allowedTCPPorts = [ 80 443 ];
 
-      services.nginx.virtualHosts.server = {
+      services.nginx.virtualHosts."server" = {
+        enableACME = true;
+        forceSSL = true;
+      };
+
+      security.acme.acceptTerms = true;
+      security.acme.defaults.email = "me@example.org";
+      security.acme.defaults.server = "https://example.com"; # self-signed only
+    };
+    jwtserver = { config, pkgs, ... }: {
+      services.jitsi-meet = {
+        enable = true;
+        hostName = "jwtserver";
+      };
+      services.jitsi-videobridge.openFirewall = true;
+      services.jicofo = {
+        config = {
+          authentication = ''
+            type = JWT
+            login-url = "jwtserver"
+          '';
+        };
+      };
+      services.prosody = {
+        enable = true;
+        authentication = "token";
+        extraConfig = ''
+          app_id = "nixos";
+          app_secret = "b+bXFmEL3eIax/vjaHvcoDgQPcat8iF59QU6yq4Sb2niTXGg";
+        '';
+
+        muc = [
+          {
+            domain = "conference.jwtserver";
+            extraConfig = ''
+              modules_enabled = { "token_verification" };
+            '';
+          }
+        ];
+        virtualHosts."jwtserver" = {
+          extraConfig = ''
+            authentication = "token";
+            allow_empty_token = false;
+          '';
+        };
+      };
+
+      networking.firewall.allowedTCPPorts = [ 80 443 ];
+
+      services.nginx.virtualHosts."jwtserver" = {
         enableACME = true;
         forceSSL = true;
       };
@@ -28,19 +78,81 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   };
 
   testScript = ''
-    server.wait_for_unit("jitsi-videobridge2.service")
-    server.wait_for_unit("jicofo.service")
-    server.wait_for_unit("nginx.service")
-    server.wait_for_unit("prosody.service")
+    for host in (server, jwtserver):
+        host.wait_for_unit("jitsi-videobridge2.service")
+        host.wait_for_unit("jicofo.service")
+        host.wait_for_unit("nginx.service")
+        host.wait_for_unit("prosody.service")
 
-    server.wait_until_succeeds(
-        "journalctl -b -u prosody -o cat | grep -q 'Authenticated as focus@auth.server'"
-    )
-    server.wait_until_succeeds(
-        "journalctl -b -u prosody -o cat | grep -q 'Authenticated as jvb@auth.server'"
-    )
+        host.wait_until_succeeds(
+            "journalctl -b -u prosody -o cat | grep -q 'Authenticated as focus@auth.'"
+        )
+        host.wait_until_succeeds(
+            "journalctl -b -u prosody -o cat | grep -q 'Authenticated as jvb@auth.'"
+        )
 
+    # Ensure that nginx is up.
     client.wait_for_unit("network.target")
     assert "<title>Jitsi Meet</title>" in client.succeed("curl -sSfkL http://server/")
+    assert "<title>Jitsi Meet</title>" in client.succeed("curl -sSfkL http://jwtserver/")
+
+    # Ensure that anonymous auth works.
+    succeeded_auth = client.wait_until_succeeds(
+        """
+            (
+                echo '<open to="server" version="1.0" xmlns="urn:ietf:params:xml:ns:xmpp-framing"/>'
+                sleep 1
+                echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
+                sleep 1
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://server/xmpp-websocket?room=NixOSRules'
+        """
+    )
+    assert '<failure' not in succeeded_auth
+    assert '<success' in succeeded_auth
+
+    # Ensure that token auth is required on the JWT server.
+    failed_auth = client.wait_until_succeeds(
+        """
+            (
+                echo '<open to="jwtserver" version="1.0" xmlns="urn:ietf:params:xml:ns:xmpp-framing"/>'
+                sleep 1
+                echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
+                sleep 1
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules'
+        """
+    )
+    assert '<success' not in failed_auth
+    assert '<failure' in failed_auth
+    assert 'token required' in failed_auth
+
+    # This JWT was generated using the server secret and has an expiration of 2100-01-01.
+    # Make sure it authenticates on the JWT server.
+    succeeded_auth = client.wait_until_succeeds(
+        """
+            (
+                echo '<open to="jwtserver" version="1.0" xmlns="urn:ietf:params:xml:ns:xmpp-framing"/>'
+                sleep 1
+                echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
+                sleep 1
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjA5Mjg4MiwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJqd3RzZXJ2ZXIiLCJzdWIiOiJqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.N9aCgvP1oOhNiv58EgD39VyNDnSGIkPb8cpFD9cg2mI'
+        """
+    )
+    assert '<failure' not in succeeded_auth
+    assert '<success' in succeeded_auth
+
+    # This JWT was generated using the incorrect server secret but is otherwise valid. Make sure it's rejected.
+    failed_auth = client.wait_until_succeeds(
+        """
+            (
+                echo '<open to="jwtserver" version="1.0" xmlns="urn:ietf:params:xml:ns:xmpp-framing"/>'
+                sleep 1
+                echo '<auth mechanism="ANONYMOUS" xmlns="urn:ietf:params:xml:ns:xmpp-sasl"/>'
+                sleep 1
+            ) | websocat --insecure --text -H='Sec-Websocket-Protocol: xmpp' 'wss://jwtserver/xmpp-websocket?room=NixOSRules&token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJuaXhvcyIsImlhdCI6MTY3MjA5Mjg4MiwiZXhwIjo0MTAyNDQ0ODAwLCJhdWQiOiJqd3RzZXJ2ZXIiLCJzdWIiOiJqd3RzZXJ2ZXIiLCJyb29tIjoiTml4T1NSdWxlcyJ9.5jCwXMFkSQ-X7mkTIpiuezFEOKYL00sr4Su2JY9_P7Q'
+        """
+    )
+    assert '<success' not in failed_auth
+    assert '<failure' in failed_auth
+    assert 'Invalid signature' in failed_auth
   '';
 })
diff --git a/pkgs/misc/jitsi-meet-prosody/default.nix b/pkgs/misc/jitsi-meet-prosody/default.nix
deleted file mode 100644
index f8e57cf12a36..000000000000
--- a/pkgs/misc/jitsi-meet-prosody/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchurl, dpkg, nixosTests }:
-
-stdenv.mkDerivation rec {
-  pname = "jitsi-meet-prosody";
-  version = "1.0.6644";
-  src = fetchurl {
-    url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "41jlcsJpcFlNdBIOAdzTUF3wOUAOS9upF/uxFQaGULc=";
-  };
-
-  dontBuild = true;
-
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $src debcontents";
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share
-    mv usr/share/jitsi-meet/prosody-plugins $out/share/
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    single-node-smoke-test = nixosTests.jitsi-meet;
-  };
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    description = "Prosody configuration for Jitsi Meet";
-    longDescription = ''
-        This package contains configuration for Prosody to be used with Jitsi Meet.
-    '';
-    homepage = "https://github.com/jitsi/jitsi-meet/";
-    license = licenses.asl20;
-    maintainers = teams.jitsi.members;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/misc/jitsi-meet-prosody/update.sh b/pkgs/misc/jitsi-meet-prosody/update.sh
deleted file mode 100755
index 3c3695b1f6ad..000000000000
--- a/pkgs/misc/jitsi-meet-prosody/update.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl pup common-updater-scripts
-
-set -eu -o pipefail
-
-version="$(curl https://download.jitsi.org/stable/ | \
-    pup 'a[href] text{}' | \
-    awk -F'[_-]' '/jitsi-meet-prosody/ {printf $4"\n"}' | \
-    sort -Vu | \
-    tail -n 1)"
-
-update-source-version jitsi-meet-prosody "$version"
diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
index 315d95e1f158..ad0fad85b2a5 100644
--- a/pkgs/servers/jicofo/default.nix
+++ b/pkgs/servers/jicofo/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jicofo";
-  version = "1.0-940";
+  version = "1.0-968";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "vx7aUHfKxG+tZ0sM8eWr1tTKf//bMxdKVhE5I4P4mLo=";
+    sha256 = "TaIS+FpzjdAO2bqYN9beMNwJTOcGmQMy49pglKzz6fQ=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
index d7a0ef8dd841..7534a2119dbc 100644
--- a/pkgs/servers/jitsi-videobridge/default.nix
+++ b/pkgs/servers/jitsi-videobridge/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "jitsi-videobridge2";
-  version = "2.2-45-ge8b20f06";
+  version = "2.2-63-g252d14bc";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    sha256 = "fbSpjLdx9xbLdp7vzHTW9B/cDf3DahpwuI4IcqEqpas=";
+    sha256 = "8MEy7km65pMXhbC7QhS8O+IcqCRLuleKwOuKJo/I7Yk=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/servers/web-apps/jitsi-meet/default.nix b/pkgs/servers/web-apps/jitsi-meet/default.nix
index 6ea75ee7a9c0..b769d858dec4 100644
--- a/pkgs/servers/web-apps/jitsi-meet/default.nix
+++ b/pkgs/servers/web-apps/jitsi-meet/default.nix
@@ -1,12 +1,17 @@
-{ lib, stdenv, fetchurl, nixosTests }:
+{ lib, stdenv, fetchurl, fetchFromGitHub, nixosTests }:
 
+let
+  # Maintainers: refer to https://github.com/jitsi/jitsi-meet-release-notes/blob/master/CHANGELOG-WEB.md
+  # When you rev this, also update the passthru.src below.
+  meetVersion = "6854";
+in
 stdenv.mkDerivation rec {
   pname = "jitsi-meet";
-  version = "1.0.6644";
+  version = "1.0.${meetVersion}";
 
   src = fetchurl {
     url = "https://download.jitsi.org/jitsi-meet/src/jitsi-meet-${version}.tar.bz2";
-    sha256 = "y1oI3nxIu7breYNPhdX7PU5GfnCyxdEbAYlyZmif2Uo=";
+    sha256 = "BOGghB1drxe241+Zk1p/DHjEAuTNyiMEx8c3lDERwP4=";
   };
 
   dontBuild = true;
@@ -22,7 +27,19 @@ stdenv.mkDerivation rec {
     single-host-smoke-test = nixosTests.jitsi-meet;
   };
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+
+    # Prosody depends on this to pull in Jitsi Meet plugins. Ensure that you update this SHA256
+    # when you rev meetVersion so Prosody rebuilds, as the backend plugins are not bundled
+    # in the build tarball from download.jitsi.org.
+    src = fetchFromGitHub {
+      repo = "jitsi-meet";
+      owner = "jitsi";
+      rev = meetVersion;
+      sha256 = "XaSXqD9uQTCuiaVW8TUVcsStWuJoGxFqVI7N5/Aq5eg=";
+    };
+  };
 
   meta = with lib; {
     description = "Secure, Simple and Scalable Video Conferences";
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 22884d6d70c1..cc2404b6121e 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, lib, libidn, openssl, makeWrapper, fetchhg
 , icu
+, jitsi-meet
 , lua
 , nixosTests
 , withLibevent ? true
@@ -8,7 +9,8 @@
 , withExtraLibs ? [ ]
 , withExtraLuaPackages ? _: [ ]
 , withOnlyInstalledCommunityModules ? [ ]
-, withCommunityModules ? [ ] }:
+, withCommunityModules ? [ ]
+, withJitsiModules ? true }:
 
 with lib;
 
@@ -18,11 +20,12 @@ let
     ]
     ++ lib.optional withLibevent p.luaevent
     ++ lib.optional withDBI p.luadbi
+    ++ lib.optionals withJitsiModules [p.luadbi p.basexx p.luaossl p.cjson]
     ++ withExtraLuaPackages p
   );
 in
 stdenv.mkDerivation rec {
-  version = "0.12.1"; # also update communityModules
+  version = "0.12.2"; # also update communityModules
   pname = "prosody";
   # The following community modules are necessary for the nixos module
   # prosody module to comply with XEP-0423 and provide a working
@@ -34,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
   src = fetchurl {
     url = "https://prosody.im/downloads/source/${pname}-${version}.tar.gz";
-    sha256 = "sha256-p+y75B8BpCUYBVk6xtFdvGy3XZx6h2x2tFbPdP9LkOU=";
+    sha256 = "sha256-tmLoJBFPnw+46Rlqqe2rdETUP5SIHLyFyddHk7k4qhY=";
   };
 
   # A note to all those merging automated updates: Please also update this
@@ -42,8 +45,8 @@ stdenv.mkDerivation rec {
   # version.
   communityModules = fetchhg {
     url = "https://hg.prosody.im/prosody-modules";
-    rev = "cce12a660b98";
-    sha256 = "sha256-dFWS1EFd2wtFnnuU4xKPnBisIdKkgMAvBtsfAEbdLjE=";
+    rev = "83afe4078e6e";
+    sha256 = "sha256-spbd3TAZPvnCibMFVI7z2qp9a+k0dcu6YG17T2chAHU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -67,6 +70,7 @@ stdenv.mkDerivation rec {
       ${concatMapStringsSep "\n" (module: ''
         cp -r $communityModules/mod_${module} $out/lib/prosody/modules/
       '') (lib.lists.unique(nixosModuleDeps ++ withCommunityModules ++ withOnlyInstalledCommunityModules))}
+      ${lib.optionalString withJitsiModules "cp -R ${jitsi-meet.src}/resources/prosody-plugins/* $out/lib/prosody/modules/"}
       wrapProgram $out/bin/prosodyctl \
         --add-flags '--config "/etc/prosody/prosody.cfg.lua"'
       make -C tools/migration install
@@ -75,7 +79,7 @@ stdenv.mkDerivation rec {
   passthru = {
     communityModules = withCommunityModules;
     tests = { inherit (nixosTests) prosody prosody-mysql; };
-  };
+  } // (if withJitsiModules then { single-node-smoke-test = nixosTests.jitsi-meet; } else {});
 
   meta = {
     description = "Open-source XMPP application server written in Lua";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6246647a2c1d..7aa2c37df3d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24061,7 +24061,9 @@ with pkgs;
 
   jitsi-meet = callPackage ../servers/web-apps/jitsi-meet { };
 
-  jitsi-meet-prosody = callPackage ../misc/jitsi-meet-prosody { };
+  jitsi-meet-prosody = callPackage ../servers/xmpp/prosody {
+    withJitsiModules = true;
+  };
 
   jitsi-videobridge = callPackage ../servers/jitsi-videobridge { };
 
