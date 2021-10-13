From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] musl: remove supportsMusl
Date: Wed, 13 Oct 2021 03:39:04 +0000
Message-ID: <141448.patch.50a957ad4e09@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/50a957ad4e0924bcb1ee31b894ceab297d918a32
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                 | 16 ----------------
 pkgs/os-specific/linux/musl/default.nix | 11 ++++++++++-
 2 files changed, 10 insertions(+), 17 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 7d9686988193..debfbad7dde6 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -107,21 +107,5 @@ in {
 
   embedded      = filterDoubles predicates.isNone;
 
-  # See https://wiki.musl-libc.org/supported-platforms.html
-  supportsMusl  = filterDoubles (
-    double: (
-      (predicates.isLinux double)
-      && (
-        (predicates.isx86 double)
-        || (predicates.isAarch32 double)
-        || (predicates.isAarch64 double)
-        || (predicates.isMips double)
-        || (predicates.isPower double)
-        || (predicates.isOr1k double)
-        || (predicates.isS390 double)
-        || ((predicates.isRiscV double) && (predicates.is64bit double))
-      )
-    )
-  );
   mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "armv7a-linux" "aarch64-linux" "powerpc64-linux" "powerpc64le-linux" "aarch64-darwin" "riscv64-linux"];
 }
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index acaa8f45927d..555e81d44396 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -147,7 +147,16 @@ stdenv.mkDerivation rec {
     homepage    = "https://musl.libc.org/";
     changelog   = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${version}";
     license     = licenses.mit;
-    platforms   = platforms.supportsMusl;
+    # See https://wiki.musl-libc.org/supported-platforms.html
+    platforms   = [
+      "i386-linux" "x86_64-linux"
+      "armv5tel-linux" "armv6l-linux" "armv7l-linux" "armv7a-linux" "aarch64-linux"
+      "mipsel-linux"
+      "powerpc64-linux" "powerpc64le-linux"
+      "or1k-linux"
+      "s390x-linux"
+      "riscv64-linux"
+    ];
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };
 }
