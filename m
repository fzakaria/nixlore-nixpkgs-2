From: "Tom Doggett" <tom@nocoolnametom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash: init at 0.15.0
Date: Fri, 20 May 2022 20:24:51 +0000
Message-ID: <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
In-Reply-To: <173799@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799/commits/cddac052378dc9a37cf8d2291d5b65252244f1ac
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stash is a private video and image organizer.

This is an initial attempt to add both a package and a service to run it.
---
 nixos/modules/module-list.nix         |   1 +
 nixos/modules/services/misc/stash.nix | 134 ++++++++++++++++++++++++++
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/stash.nix                 |  19 ++++
 pkgs/servers/stash/default.nix        |  81 ++++++++++++++++
 pkgs/top-level/all-packages.nix       |   2 +
 6 files changed, 238 insertions(+)
 create mode 100644 nixos/modules/services/misc/stash.nix
 create mode 100644 nixos/tests/stash.nix
 create mode 100644 pkgs/servers/stash/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 35de34aac10c..6da5b6158e0e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -626,6 +626,7 @@
   ./services/misc/spice-vdagentd.nix
   ./services/misc/ssm-agent.nix
   ./services/misc/sssd.nix
+  ./services/misc/stash.nix
   ./services/misc/subsonic.nix
   ./services/misc/sundtek.nix
   ./services/misc/svnserve.nix
diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
new file mode 100644
index 000000000000..6c8a86072fb2
--- /dev/null
+++ b/nixos/modules/services/misc/stash.nix
@@ -0,0 +1,134 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.stash;
+  opt = options.services.stash;
+
+in {
+
+  options.services.stash = {
+    enable = lib.mkEnableOption "Enable Stash service";
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "stash";
+      description = "User account under which Stash runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "stash";
+      description = "Group under which Stash runs.";
+    };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "The ip address for the host that stash is listening to.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.int;
+      default = 9999;
+      description = "The port that stash serves to.";
+    };
+
+    externalHost = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      description = "Needed in some cases when you use a reverse proxy.";
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/stash";
+      description = "Path where to store data files.";
+    };
+
+    ffmpegPkg = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.ffmpeg;
+      defaultText = lib.literalExpression "pkgs.ffmpeg";
+      description = "FFMpeg package to use.";
+    };
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.stash;
+      defaultText = lib.literalExpression "pkgs.stash";
+      description = "Stash package to use.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable (let
+    stashPython = pkgs.python3.withPackages (ps: with ps; [
+      cloudscraper
+      configparser
+      # libpath
+      progressbar
+      requests
+      # youtube_dl
+    ]);
+    stashPackages = with pkgs; [
+      stashPython
+      bashInteractive
+      openssl
+      sqlite
+      cfg.ffmpegPkg
+    ];
+  in {
+    environment.systemPackages = stashPackages;
+
+    systemd.services.stash = {
+      enable = true;
+      description = "Stash daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      restartIfChanged = true; # Whether to restart on a nixos-rebuild
+      environment = {
+        STASH_HOST = cfg.host;
+        STASH_PORT = toString cfg.port;
+        STASH_EXTERNAL_HOST = toString cfg.externalHost;
+      };
+
+      path = stashPackages;
+
+      preStart = ''
+        mkdir -p ~/.stash && chmod 777 ~/.stash;
+        rm -f ~/.stash/ffmpeg && ln -s ${cfg.ffmpegPkg}/bin/ffmpeg ~/.stash/ffmpeg;
+        rm -f ~/.stash/ffprobe && ln -s ${cfg.ffmpegPkg}/bin/ffprobe ~/.stash/ffprobe;
+      '';
+
+      script = "${cfg.package}/bin/stash";
+      scriptArgs = "--nobrowser";
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        # User and group
+        User = cfg.user;
+        Group = cfg.group;
+      };
+    };
+
+    users.users = lib.mkMerge [
+      (lib.mkIf (cfg.user == "stash") {
+        stash = {
+          isSystemUser = true;
+          group = cfg.group;
+          home = cfg.dataDir;
+          createHome = true;
+        };
+      })
+      (lib.attrsets.setAttrByPath [ cfg.user "packages" ] ([ cfg.package ] ++ stashPackages))
+    ];
+
+    users.groups = lib.optionalAttrs (cfg.group == "stash") {
+      stash = {
+      };
+    };
+  });
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e86dda9cb3d2..0c76ed0916a8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -509,6 +509,7 @@ in
   sslh = handleTest ./sslh.nix {};
   sssd = handleTestOn ["x86_64-linux"] ./sssd.nix {};
   sssd-ldap = handleTestOn ["x86_64-linux"] ./sssd-ldap.nix {};
+  stash = handleTest ./stash.nix {};
   starship = handleTest ./starship.nix {};
   step-ca = handleTestOn ["x86_64-linux"] ./step-ca.nix {};
   strongswan-swanctl = handleTest ./strongswan-swanctl.nix {};
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
new file mode 100644
index 000000000000..9cd4e60b55cc
--- /dev/null
+++ b/nixos/tests/stash.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "stash";
+  meta = with pkgs.lib; {
+    maintainers = with maintainers; [ nocoolnametom ];
+  };
+
+  nodes.machine = { pkgs, ... }: {
+    services.stash = {
+      enable = true;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("stash.service")
+    machine.wait_until_succeeds(
+        "curl --fail -L http://localhost:9999/"
+    )
+  '';
+})
diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
new file mode 100644
index 000000000000..391fe7f3f632
--- /dev/null
+++ b/pkgs/servers/stash/default.nix
@@ -0,0 +1,81 @@
+{ pkgs, lib, stdenv
+, fetchurl
+, autoPatchelfHook
+, openssl
+, ffmpeg
+, sqlite
+, makeWrapper
+}:
+
+let
+  version = "0.15.0";
+
+  platforms = {
+    aarch64-darwin = {
+      name = "macos-applesilicon";
+      sha256 = "sha256-m2GzcfuhixCTur89HsAfpY0hT4C4j7nvdsOK5zjVPqQ=";
+    };
+    aarch64-linux = {
+      name = "linux-arm64v8";
+      sha256 = "sha256-P7HB5i0DAoNDFvBhrkvr8yrKvEEUX22WTstAlxmhcC8=";
+    };
+    armv6l-linux = {
+      name = "linux-arm32v6";
+      sha256 = "sha256-P/tj+P5m3xTZlEohe0VdWsJwuarpkNF00Z+bQHSRBHY=";
+    };
+    armv7l-linux = {
+      name = "linux-arm32v7";
+      sha256 = "sha256-B6ocSKrSJEcY+lTpaweTWyZ/uZhavlUv4DkZ0mq4gQU=";
+    };
+    x86_64-darwin = {
+      name = "macos-intel";
+      sha256 = "sha256-/T1GkQT/FB/+5nQahIfOi9S0ycO50buMqLwNyJm3uK0=";
+    };
+    x86_64-linux = {
+      name = "linux";
+      sha256 = "sha256-QC1/OJAjMqNAV20nmL+DfPlsbtjLib5XKiugdknGAHM=";
+    };
+  };
+
+  plat = if (lib.hasAttrByPath [ stdenv.hostPlatform.system ] platforms)
+    then platforms.${stdenv.hostPlatform.system}
+    else throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
+in stdenv.mkDerivation rec {
+  inherit version;
+
+  name = "stash-${version}";
+
+  executable = fetchurl {
+    inherit (plat) sha256;
+    url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-${plat.name}";
+    executable = true;
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ffmpeg
+    openssl
+    sqlite
+    makeWrapper
+    (pkgs.python3.withPackages (p: with p; [ requests configparser progressbar cloudscraper ]))
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    makeWrapper "${executable}" "$out/bin/stash" \
+      --prefix PATH ":" "${lib.makeBinPath [ ffmpeg ]}"
+  '';
+
+  meta = with lib; {
+    description = "Private video and image server";
+    license = licenses.gpl3;
+    homepage = "https://stashapp.cc";
+    maintainers = with lib.maintainers; [ nocoolnametom ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98186dd4c455..10147863f306 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22559,6 +22559,8 @@ with pkgs;
       # see also openssl, which has/had this same trick
   };
 
+  stash = callPackage ../servers/stash { };
+
   sickgear = callPackage ../servers/sickbeard/sickgear.nix { };
 
   sipwitch = callPackage ../servers/sip/sipwitch { };
