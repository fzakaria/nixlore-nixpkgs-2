From: "Steven Roose" <steven@stevenroose.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] peertube: init at 3.3.0
Date: Thu, 09 Sep 2021 20:08:28 +0000
Message-ID: <137220.patch.490b2147f142@nixpkgs.nixlore.dev>
In-Reply-To: <137220@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220/commits/490b2147f14265eecfb5933ac61531dcfe467e37
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/client.nix          |  30 ++++++
 pkgs/servers/peertube/default.nix         | 118 ++++++++++++++++++++++
 pkgs/servers/peertube/fix_yarn_lock.patch |  28 +++++
 pkgs/servers/peertube/server.nix          |  28 +++++
 pkgs/top-level/all-packages.nix           |   5 +
 5 files changed, 209 insertions(+)
 create mode 100644 pkgs/servers/peertube/client.nix
 create mode 100644 pkgs/servers/peertube/default.nix
 create mode 100644 pkgs/servers/peertube/fix_yarn_lock.patch
 create mode 100644 pkgs/servers/peertube/server.nix

diff --git a/pkgs/servers/peertube/client.nix b/pkgs/servers/peertube/client.nix
new file mode 100644
index 000000000000..0173ebadfafb
--- /dev/null
+++ b/pkgs/servers/peertube/client.nix
@@ -0,0 +1,30 @@
+{ yarnModulesConfig, mkYarnModulesFixed, server, sources, version, nodejs, stdenv }:
+rec {
+  modules = mkYarnModulesFixed rec {
+    inherit version;
+    pname = "peertube-client-yarn-modules";
+    name = "${pname}-${version}";
+    packageJSON = "${sources}/client/package.json";
+    yarnLock = "${sources}/client/yarn.lock";
+    pkgConfig = yarnModulesConfig;
+  };
+  dist = stdenv.mkDerivation {
+    inherit version;
+    pname = "peertube-client";
+    src = sources;
+    buildPhase = ''
+      ln -s ${server.modules}/node_modules .
+      cp -a ${modules}/node_modules client/
+      chmod -R +w client/node_modules
+      patchShebangs .
+      npm run build:client
+    '';
+
+    installPhase = ''
+      mkdir $out
+      cp -a client/dist $out
+    '';
+
+    buildInputs = [ nodejs ];
+  };
+}
diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
new file mode 100644
index 000000000000..a3d12cb87a14
--- /dev/null
+++ b/pkgs/servers/peertube/default.nix
@@ -0,0 +1,118 @@
+{ light ? null, pkgs, stdenv, lib, fetchurl, fetchFromGitHub, callPackage
+, nodejs ? pkgs.nodejs-14_x
+, jq, youtube-dl, nodePackages, yarn2nix-moretea }:
+
+let
+  version = "3.3.0";
+
+  source = fetchFromGitHub {
+    owner = "Chocobozzz";
+    repo = "PeerTube";
+    rev = "v${version}";
+    sha256 = "0b8i9cx53wlqw048wr62jjp5n90vawmd2sp3qzn4gb89ih5qiprv";
+  };
+
+  patchedSource = stdenv.mkDerivation {
+    pname = "peertube";
+    inherit version;
+    src = source;
+    phases = [ "unpackPhase" "patchPhase" "installPhase" ];
+    patches = [ ./fix_yarn_lock.patch ];
+    installPhase = ''
+      mkdir $out
+      cp -a . $out/
+    '';
+  };
+  yarnModulesConfig = {
+    bcrypt = {
+      buildInputs = [ nodePackages.node-pre-gyp ];
+
+      postInstall = let
+        bcrypt_version = "5.0.1";
+        bcrypt_lib = fetchurl {
+          url = "https://github.com/kelektiv/node.bcrypt.js/releases/download/v${bcrypt_version}/bcrypt_lib-v${bcrypt_version}-napi-v3-linux-x64-glibc.tar.gz";
+          sha256 = "3R3dBZyPansTuM77Nmm3f7BbTDkDdiT2HQIrti2Ottc=";
+        };
+      in ''
+        if [ "${bcrypt_version}" != "$(cat package.json | ${jq}/bin/jq -r .version)" ]; then
+          echo "Mismatching version please update bcrypt in derivation"
+          false
+        fi
+        mkdir -p lib/binding && tar -C lib/binding -xf ${bcrypt_lib}
+        patchShebangs ../@mapbox/node-pre-gyp/bin/node-pre-gyp
+        npm run install
+      '';
+    };
+
+    utf-8-validate = {
+      buildInputs = [ nodePackages.node-gyp-build ];
+    };
+
+    youtube-dl = {
+      postInstall = ''
+        mkdir bin
+        ln -s ${youtube-dl}/bin/youtube-dl bin/youtube-dl
+        cat > bin/details <<EOF
+        {"version":"${youtube-dl.version}","path":null,"exec":"youtube-dl"}
+        EOF
+      '';
+    };
+  };
+
+  mkYarnModulesFixed = args: (yarn2nix-moretea.mkYarnModules args).overrideAttrs(old: {
+    # This hack permits to workaround the fact that the yarn.lock
+    # file doesn't respect the semver requirements
+    buildPhase = builtins.replaceStrings [" ./package.json"] [" /dev/null; cp deps/*/package.json ."] old.buildPhase;
+  });
+
+  server = callPackage ./server.nix {
+    inherit version yarnModulesConfig mkYarnModulesFixed;
+    sources = patchedSource;
+  };
+
+  client = callPackage ./client.nix {
+    inherit server version yarnModulesConfig mkYarnModulesFixed;
+    sources = patchedSource;
+  };
+
+in stdenv.mkDerivation rec {
+  inherit version;
+  pname = "peertube";
+  src = patchedSource;
+
+  buildPhase = ''
+    ln -s ${server.modules}/node_modules .
+    rm -rf dist
+    cp -a ${server.dist}/dist dist
+    rm -rf client/dist
+    cp -a ${client.dist}/dist client/
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -a * $out
+    ln -s /tmp $out/.cache
+  '';
+
+  meta = {
+    description = "A free software to take back control of your videos";
+    longDescription = ''
+      PeerTube aspires to be a decentralized and free/libre alternative to video
+      broadcasting services.
+      PeerTube is not meant to become a huge platform that would centralize
+      videos from all around the world. Rather, it is a network of
+      inter-connected small videos hosters.
+      Anyone with a modicum of technical skills can host a PeerTube server, aka
+      an instance. Each instance hosts its users and their videos. In this way,
+      every instance is created, moderated and maintained independently by
+      various administrators.
+      You can still watch from your account videos hosted by other instances
+      though if the administrator of your instance had previously connected it
+      with other instances.
+    '';
+    license = lib.licenses.agpl3Plus;
+    homepage = "https://joinpeertube.org/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ immae stevenroose ];
+  };
+}
diff --git a/pkgs/servers/peertube/fix_yarn_lock.patch b/pkgs/servers/peertube/fix_yarn_lock.patch
new file mode 100644
index 000000000000..1f1f2e6b0894
--- /dev/null
+++ b/pkgs/servers/peertube/fix_yarn_lock.patch
@@ -0,0 +1,28 @@
+diff --git a/client/yarn.lock b/client/yarn.lock
+index 79ab1e2a8..8498d4eca 100644
+--- a/client/yarn.lock
++++ b/client/yarn.lock
+@@ -5765,7 +5765,8 @@ http-errors@~1.7.2:
+ 
+ "http-node@github:feross/http-node#webtorrent":
+   version "1.2.0"
+-  resolved "https://codeload.github.com/feross/http-node/tar.gz/342ef8624495343ffd050bd0808b3750cf0e3974"
++  resolved "https://codeload.github.com/feross/http-node/tar.gz/342ef8624495343ffd050bd0808b3750cf0e3974#33fa312d37f0000b17acdb1a5086565400419a13"
++  integrity sha1-M/oxLTfwAAsXrNsaUIZWVABBmhM=
+   dependencies:
+     chrome-net "^3.3.3"
+     freelist "^1.0.3"
+diff --git a/yarn.lock b/yarn.lock
+index b2d5a594c..3ef003ce1 100644
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -4142,7 +4142,8 @@ http-errors@~1.7.2:
+ 
+ "http-node@github:feross/http-node#webtorrent":
+   version "1.2.0"
+-  resolved "https://codeload.github.com/feross/http-node/tar.gz/342ef8624495343ffd050bd0808b3750cf0e3974"
++  resolved "https://codeload.github.com/feross/http-node/tar.gz/342ef8624495343ffd050bd0808b3750cf0e3974#33fa312d37f0000b17acdb1a5086565400419a13"
++  integrity sha1-M/oxLTfwAAsXrNsaUIZWVABBmhM=
+   dependencies:
+     chrome-net "^3.3.3"
+     freelist "^1.0.3"
diff --git a/pkgs/servers/peertube/server.nix b/pkgs/servers/peertube/server.nix
new file mode 100644
index 000000000000..b857ea525c35
--- /dev/null
+++ b/pkgs/servers/peertube/server.nix
@@ -0,0 +1,28 @@
+{ yarnModulesConfig, mkYarnModulesFixed, sources, version, nodejs, stdenv }:
+rec {
+  modules = mkYarnModulesFixed rec {
+    inherit version;
+    pname = "peertube-server-yarn-modules";
+    name = "${pname}-${version}";
+    packageJSON = "${sources}/package.json";
+    yarnLock = "${sources}/yarn.lock";
+    pkgConfig = yarnModulesConfig;
+  };
+  dist = stdenv.mkDerivation {
+    inherit version;
+    pname = "peertube-server";
+    src = sources;
+    buildPhase = ''
+      ln -s ${modules}/node_modules .
+      patchShebangs scripts/build/server.sh
+      npm run build:server
+    '';
+
+    installPhase = ''
+      mkdir $out
+      cp -a dist $out
+    '';
+
+    nativeBuildInputs = [ nodejs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 551678ca4a20..2b231cef02ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26862,6 +26862,11 @@ with pkgs;
 
   peek = callPackage ../applications/video/peek { };
 
+  peertube = callPackage ../servers/peertube {
+    # until v15 is supported but using default version
+    nodejs = pkgs.nodejs-14_x;
+  };
+
   pflask = callPackage ../os-specific/linux/pflask {};
 
   pfsshell = callPackage ../tools/misc/pfsshell { };
