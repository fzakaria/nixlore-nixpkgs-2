From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glibc: disable warning about _FORTIFY_SOURCE >2
Date: Mon, 16 Jan 2023 18:08:36 +0000
Message-ID: <211122.patch.01412745f527@nixpkgs.nixlore.dev>
In-Reply-To: <211122@nixpkgs.nixlore.dev>
References: <211122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211122/commits/01412745f527f70f6263e6493754e0e48d6eb3af
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix        |  3 +++
 .../libraries/glibc/fortify-source-warning.patch   | 14 ++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/glibc/fortify-source-warning.patch

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 780a3e091daf..5df5bad41e8b 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -88,6 +88,9 @@ stdenv.mkDerivation ({
       ./nix-nss-open-files.patch
 
       ./0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
+
+      /* Disable warning about _FORTIFY_SOURCE >2 */
+      ./fortify-source-warning.patch
     ]
     ++ lib.optional stdenv.hostPlatform.isMusl ./fix-rpc-types-musl-conflicts.patch
     ++ lib.optional stdenv.buildPlatform.isDarwin ./darwin-cross-build.patch;
diff --git a/pkgs/development/libraries/glibc/fortify-source-warning.patch b/pkgs/development/libraries/glibc/fortify-source-warning.patch
new file mode 100644
index 000000000000..8f202ab14f47
--- /dev/null
+++ b/pkgs/development/libraries/glibc/fortify-source-warning.patch
@@ -0,0 +1,14 @@
+diff --git a/include/features.h b/include/features.h
+index 7d2c7a4f..15909cc5 100644
+--- a/include/features.h
++++ b/include/features.h
+@@ -420,9 +420,6 @@
+ #  endif
+ #  define __USE_FORTIFY_LEVEL 3
+ # elif _FORTIFY_SOURCE > 1
+-#  if _FORTIFY_SOURCE > 2
+-#   warning _FORTIFY_SOURCE > 2 is treated like 2 on this platform
+-#  endif
+ #  define __USE_FORTIFY_LEVEL 2
+ # else
+ #  define __USE_FORTIFY_LEVEL 1
