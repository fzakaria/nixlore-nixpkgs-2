From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ghidra.patches.scale-by-2: init
Date: Mon, 06 Feb 2023 17:39:26 +0000
Message-ID: <214970.patch.2606e179b120@nixpkgs.nixlore.dev>
In-Reply-To: <214970@nixpkgs.nixlore.dev>
References: <214970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214970/commits/2606e179b120dfd753bcfe403b6cb9d28f5d0b43
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix          |  1 +
 .../ghidra/patches/scale-by-2/default.nix     | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/patches/scale-by-2/default.nix

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 971f29320b6d..a39567831b75 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -276,6 +276,7 @@ stdenv.mkDerivation rec {
       '';
     };
     patches = {
+      scale-by-2 = callPackage ./patches/scale-by-2 { };
     };
   };
 
diff --git a/pkgs/tools/security/ghidra/patches/scale-by-2/default.nix b/pkgs/tools/security/ghidra/patches/scale-by-2/default.nix
new file mode 100644
index 000000000000..174e3b3b0e47
--- /dev/null
+++ b/pkgs/tools/security/ghidra/patches/scale-by-2/default.nix
@@ -0,0 +1,23 @@
+{ lib }:
+
+# based on https://gist.github.com/nstarke/baa031e0cab64a608c9bd77d73c50fc6
+{
+  name = "ghidra-patch-scale-by-2";
+  postPatch = ''
+    replaceSymlinkWithFile() {
+      if [ -L "$1" ]; then
+        cp --remove-destination "$(readlink "$1")" "$1"
+      fi
+    }
+
+    d=lib/ghidra/support
+    cd $out/$d
+    f=launch.properties
+    s='VMARGS_LINUX=-Dsun.java2d.uiScale=2'
+    if ! grep -q -x -F "$s" $f; then
+      replaceSymlinkWithFile $f
+      chmod +w $f
+      printf "%s\n" "$s" >> $f
+    fi
+  '';
+}
