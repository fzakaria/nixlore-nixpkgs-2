From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: fix cross-compilation
Date: Tue, 01 Aug 2023 16:40:15 +0000
Message-ID: <246602.patch.ee67509c2115@nixpkgs.nixlore.dev>
In-Reply-To: <246602@nixpkgs.nixlore.dev>
References: <246602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246602/commits/ee67509c2115b85e61aab2d6cfbee0d59afca415
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation issues were already sorted out upstream.
Reference patches until next version is out.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/p11-kit/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index 7f545958e71b..c1f6813c64b5 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , docbook-xsl-nons
 , gtk-doc
@@ -50,6 +51,20 @@ stdenv.mkDerivation rec {
     libtasn1
   ];
 
+  # p11-kit fixed cross-compiling after release 0.25.0 upstream, remove patches when bumping the next time
+  patches = [
+    (fetchpatch {
+      name = "strerror-compiler-check";
+      url = "https://github.com/p11-glue/p11-kit/commit/3ba2c55dfdc8ff20de369f07f6c57d08718d3add.patch";
+      sha256 = "sha256-2TYukpRg+pcqPJQzDsjGbTccFh40w5fiitcFsQvKkZg=";
+    })
+    (fetchpatch {
+      name = "strerror-gnu-source-check";
+      url = "https://github.com/p11-glue/p11-kit/commit/7aa6251bf4ce36d027d53c9c96bb05f90ef7eb5b.patch";
+      sha256 = "sha256-NfZcePjuDoeU0zKar3CezqXKIr9/vyg5Z3wCJd2bxOk=";
+    })
+  ];
+
   autoreconfPhase = ''
     NOCONFIGURE=1 ./autogen.sh
   '';
