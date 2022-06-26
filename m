From: "Garrit Franke" <32395585+garritfra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qbe: unstable-2022-04-11 -> 1.0
Date: Sun, 26 Jun 2022 18:09:48 +0000
Message-ID: <179231.patch.ef495cf0c7eb@nixpkgs.nixlore.dev>
In-Reply-To: <179231@nixpkgs.nixlore.dev>
References: <179231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179231/commits/ef495cf0c7eb44bae8c38fa67257e6d8b3edc6c8
X-GitHub-Login: garritfra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/qbe/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
index 2615a9406685..a67dec59a2bc 100644
--- a/pkgs/development/compilers/qbe/default.nix
+++ b/pkgs/development/compilers/qbe/default.nix
@@ -6,12 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "qbe";
-  version = "unstable-2022-04-11";
+  version = "1.0";
 
-  src = fetchgit {
-    url = "git://c9x.me/qbe.git";
-    rev = "2caa26e388b1c904d2f12fb09f84df7e761d8331";
-    sha256 = "sha256-TNKHKX/PbrNIQJ+Q50KemfcigEBKe7gmJzTjB6ofYL8=";
+  src = fetchurl {
+    url = "https://c9x.me/compile/release/qbe-${version}.tar.xz";
+    sha256 = "257ef3727c462795f8e599771f18272b772beb854aacab97e0fda70c13745e0c";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
