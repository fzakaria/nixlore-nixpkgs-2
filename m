From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] guile-reader: 0.6.2 -> 0.6.3
Date: Sun, 11 Oct 2020 01:05:22 +0000
Message-ID: <100193.patch.cb4562f41d49@nixpkgs.nixlore.dev>
In-Reply-To: <100193@nixpkgs.nixlore.dev>
References: <100193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100193/commits/cb4562f41d4933f151e1511a751890c75f8b245e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-reader/default.nix            | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
index aee74c0ac4dc..392babc096a4 100644
--- a/pkgs/development/guile-modules/guile-reader/default.nix
+++ b/pkgs/development/guile-modules/guile-reader/default.nix
@@ -5,20 +5,13 @@ with stdenv.lib;
 stdenv.mkDerivation rec {
 
   pname = "guile-reader";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchurl {
     url = "http://download.savannah.nongnu.org/releases/guile-reader/${pname}-${version}.tar.gz";
-    sha256 = "0592s2s8ampqmqwilc4fvcild6rb9gy79di6vxv5kcdmv23abkgx";
+    sha256 = "sha256-OMK0ROrbuMDKt42QpE7D6/9CvUEMW4SpEBjO5+tk0rs=";
   };
 
-  patches = [
-    (fetchpatch {
-       name = "0001-fix-prototypes.patch";
-       url = "https://aur.archlinux.org/cgit/aur.git/plain/reader_flag.patch?h=guile-reader&id=63ac0413a1aa65eb6a0db57bc16ef4481b70dc31";
-       sha256 = "01ar34xgpxyli8v2bk4kj6876kyrxhxhfpv9v07lx36d254bzrjb";
-     }) ];
-
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ gperf guile guile-lib libffi ];
 
