From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ghidra.patches.use-vmargs-env: init DISABLED just a demo
Date: Mon, 06 Feb 2023 17:39:28 +0000
Message-ID: <214970.patch.2e71aee54443@nixpkgs.nixlore.dev>
In-Reply-To: <214970@nixpkgs.nixlore.dev>
References: <214970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214970/commits/2e71aee54443903215b207fadf8dc30d20f54690
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix          |  2 ++
 .../ghidra/patches/use-vmargs-env/default.nix | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/patches/use-vmargs-env/default.nix

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 438ba85d8b90..07fb6b871b92 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -279,6 +279,8 @@ stdenv.mkDerivation rec {
       scale-by-2 = callPackage ./patches/scale-by-2 { };
       # patch is broken, just a demo how to add files
       #flatlaf-dark-theme = callPackage ./patches/flatlaf-dark-theme { };
+      # patch is broken, just a demo how to patch files
+      #use-vmargs-env = callPackage ./patches/use-vmargs-env { };
     };
   };
 
diff --git a/pkgs/tools/security/ghidra/patches/use-vmargs-env/default.nix b/pkgs/tools/security/ghidra/patches/use-vmargs-env/default.nix
new file mode 100644
index 000000000000..ae8f97d1e1a0
--- /dev/null
+++ b/pkgs/tools/security/ghidra/patches/use-vmargs-env/default.nix
@@ -0,0 +1,21 @@
+{ lib }:
+
+{
+  name = "ghidra-patch-use-vmargs-env";
+  postPatch = ''
+    replaceSymlinkWithFile() {
+      if [ -L "$1" ]; then
+        cp --remove-destination "$(readlink "$1")" "$1"
+      fi
+    }
+
+    d=lib/ghidra
+    cd $out/$d
+    f=ghidraRun
+    replaceSymlinkWithFile $f
+    substituteInPlace $f \
+      --replace \
+        'Ghidra "''${MAXMEM}" "" ghidra.GhidraRun' \
+        'Ghidra "''${MAXMEM}" "$VMARGS" ghidra.GhidraRun'
+  '';
+}
