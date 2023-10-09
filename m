From: "David Matthew" <20064752+matt0089@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] man-pages: refactor buildPhase
Date: Mon, 09 Oct 2023 20:24:23 +0000
Message-ID: <260065.patch.139cb84e2c1b@nixpkgs.nixlore.dev>
In-Reply-To: <260065@nixpkgs.nixlore.dev>
References: <260065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260065/commits/139cb84e2c1bced14d88089926e49add687841d0
X-GitHub-Login: matt0089
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for man-pages-5.x consists of only
installing man pages.  The build has changed
significantly in man-pages-6.x. Now there's a
make `build` target that builds the documantation
using `groff`.  There are also sub targets
`build-catman`, `build-html`, etc. to build different
output formats.

For now, choose to build target `build-catman` only,
which builds man pages for use in the terminal.
---
 pkgs/data/documentation/man-pages/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/documentation/man-pages/default.nix b/pkgs/data/documentation/man-pages/default.nix
index c551c0176d86..92126f4a38c4 100644
--- a/pkgs/data/documentation/man-pages/default.nix
+++ b/pkgs/data/documentation/man-pages/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, groff, fetchurl }:
 
 stdenv.mkDerivation rec {
   pname = "man-pages";
@@ -9,7 +9,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ibFEXP4uPei9E5dYx48Is3gTz/IXufscjfVf2UB4daY=";
   };
 
+  buildInputs = [
+    groff
+  ];
+
   makeFlags = [ "prefix=$(out)" ];
+
+  # Only build regular man pages
+  # Don't build html or pdf for now
+  buildFlags = [ "build-catman" ];
+
   postInstall = ''
     # conflict with shadow-utils
     rm $out/share/man/man5/passwd.5 \
