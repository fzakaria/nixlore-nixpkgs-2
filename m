From: "Steven Pease" <peasteven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] installApplication: init
Date: Sat, 27 Nov 2021 05:05:37 +0000
Message-ID: <147567.patch.0a8c91ef3b4d@nixpkgs.nixlore.dev>
In-Reply-To: <147567@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567/commits/0a8c91ef3b4d862466bd366bb9beb82761942b6e
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/installApplication/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/darwin-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/installApplication/default.nix

diff --git a/pkgs/os-specific/darwin/installApplication/default.nix b/pkgs/os-specific/darwin/installApplication/default.nix
new file mode 100644
index 000000000000..788890c0440e
--- /dev/null
+++ b/pkgs/os-specific/darwin/installApplication/default.nix
@@ -0,0 +1,43 @@
+{ cpio, fetchurl, fixDarwinDylibNames, lib, stdenvNoCC, undmg, unpkg, unzip }:
+{ description, homepage, license, maintainers, pname, sha256, url, version }:
+
+stdenvNoCC.mkDerivation rec {
+  inherit pname version;
+
+  nativeBuildInputs = [ cpio fixDarwinDylibNames undmg unpkg unzip ];
+
+  sourceRoot = ".";
+  src = fetchurl {
+    name = builtins.replaceStrings [ "%20" ] [ "-" ] (builtins.head (builtins.match ".*/([^/]+)" url));
+    inherit url sha256;
+  };
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  installPhase = ''
+      # .dmg files or compressed Applications
+      app=( ./*.app )
+      if [ ! -z "$app" ]; then
+        mkdir -p $out/Applications
+        mv -n "$app" $out/Applications/
+      fi
+
+      # .pkg files
+      if [ -d "./usr/local" ]; then
+        mv -n ./usr/local/* $out/
+      fi
+
+      if [ ! -L "./Applications" ] && [ -d "./Applications" ]; then
+        mkdir -p $out/Applications
+        mv -n ./Applications/*.app $out/Applications/
+      fi
+    '';
+
+  meta = with lib; {
+    description = description;
+    homepage = homepage;
+    license = licenses."${license}";
+    maintainers = forEach maintainers (x: maintainers."${maintainer}");
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 2e031e27307a..af6a998d442d 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -199,4 +199,6 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
 
+  installApplication = callPackage ../os-specific/darwin/installApplication {};
+
 })
