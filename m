From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] darwin.checkReexportsHook: reimplement with rewrite-tbd
Date: Tue, 19 Jul 2022 14:08:40 +0000
Message-ID: <182094.patch.b2c1491e3844@nixpkgs.nixlore.dev>
In-Reply-To: <182094@nixpkgs.nixlore.dev>
References: <182094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182094/commits/b2c1491e384446580780162135c58fcd85c482e1
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unclear if this is still useful, given it's used in exactly one place.
---
 pkgs/os-specific/darwin/rewrite-tbd/setup-hook.sh | 8 ++++++++
 pkgs/top-level/darwin-packages.nix                | 4 ++--
 2 files changed, 10 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/rewrite-tbd/setup-hook.sh

diff --git a/pkgs/os-specific/darwin/rewrite-tbd/setup-hook.sh b/pkgs/os-specific/darwin/rewrite-tbd/setup-hook.sh
new file mode 100644
index 000000000000..1ec4989edbe3
--- /dev/null
+++ b/pkgs/os-specific/darwin/rewrite-tbd/setup-hook.sh
@@ -0,0 +1,8 @@
+fixupOutputHooks+=('checkTbdReexports')
+
+checkTbdReexports() {
+  while IFS= read -r -d $'\0' tbd; do
+    echo "checkTbdRexports: checking re-exports in $tbd"
+    rewrite-tbd -r "$NIX_STORE" "$tbd"
+  done < <(find "$prefix" -type f -name '*.tbd' -print0)
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 47dd47aedea6..220c4d2ed170 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -110,8 +110,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
   rewrite-tbd = callPackage ../os-specific/darwin/rewrite-tbd { };
 
   checkReexportsHook = pkgs.makeSetupHook {
-    deps = [ pkgs.darwin.print-reexports ];
-  } ../os-specific/darwin/print-reexports/setup-hook.sh;
+    deps = [ pkgs.darwin.rewrite-tbd ];
+  } ../os-specific/darwin/rewrite-tbd/setup-hook.sh;
 
   sigtool = callPackage ../os-specific/darwin/sigtool { };
 
