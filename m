From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] musl: move platforms into doubles for use elsewhere
Date: Wed, 13 Oct 2021 03:39:03 +0000
Message-ID: <141448.patch.9d75aeba0488@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/9d75aeba0488dc43560bcfb1a60d6a5ce4a725d1
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                 | 18 +++++++++++++++++-
 pkgs/os-specific/linux/musl/default.nix | 17 +----------------
 2 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index a639f2ec5eba..7d9686988193 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -67,7 +67,7 @@ let
   filterDoubles = f: map parse.doubleFromSystem (lists.filter f allParsed);
 
 in {
-  inherit all filterDoubles;
+  inherit all;
 
   none = [];
 
@@ -107,5 +107,21 @@ in {
 
   embedded      = filterDoubles predicates.isNone;
 
+  # See https://wiki.musl-libc.org/supported-platforms.html
+  supportsMusl  = filterDoubles (
+    double: (
+      (predicates.isLinux double)
+      && (
+        (predicates.isx86 double)
+        || (predicates.isAarch32 double)
+        || (predicates.isAarch64 double)
+        || (predicates.isMips double)
+        || (predicates.isPower double)
+        || (predicates.isOr1k double)
+        || (predicates.isS390 double)
+        || ((predicates.isRiscV double) && (predicates.is64bit double))
+      )
+    )
+  );
   mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "armv7a-linux" "aarch64-linux" "powerpc64-linux" "powerpc64le-linux" "aarch64-darwin" "riscv64-linux"];
 }
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index 6bab5b78992c..acaa8f45927d 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -147,22 +147,7 @@ stdenv.mkDerivation rec {
     homepage    = "https://musl.libc.org/";
     changelog   = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${version}";
     license     = licenses.mit;
-    # See https://wiki.musl-libc.org/supported-platforms.html
-    platforms   = platforms.filterDoubles (
-      double: with systems.inspect.predicates; (
-        (isLinux double)
-        && (
-          (isx86 double)
-          || (isAarch32 double)
-          || (isAarch64 double)
-          || (isMips double)
-          || (isPower double)
-          || (isOr1k double)
-          || (isS390 double)
-          || ((isRiscV double) && (is64bit double))
-        )
-      )
-    );
+    platforms   = platforms.supportsMusl;
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };
 }
