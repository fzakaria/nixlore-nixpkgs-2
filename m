From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Samtools: 1.13 -> 1.17
Date: Wed, 12 Apr 2023 08:55:10 +0000
Message-ID: <225865.patch.d69d242b7bca@nixpkgs.nixlore.dev>
In-Reply-To: <225865@nixpkgs.nixlore.dev>
References: <225865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225865/commits/d69d242b7bcaa8bbadc87a68be84eb5719e35585
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
 - https://github.com/samtools/samtools/releases/tag/1.14
 - https://github.com/samtools/samtools/releases/tag/1.15
 - https://github.com/samtools/samtools/releases/tag/1.15.1
 - https://github.com/samtools/samtools/releases/tag/1.16
 - https://github.com/samtools/samtools/releases/tag/1.16.1
 - https://github.com/samtools/samtools/releases/tag/1.17
---
 .../science/biology/samtools/default.nix            | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/biology/samtools/default.nix b/pkgs/applications/science/biology/samtools/default.nix
index c72dd1b19077..5e18d5ead58a 100644
--- a/pkgs/applications/science/biology/samtools/default.nix
+++ b/pkgs/applications/science/biology/samtools/default.nix
@@ -2,22 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "samtools";
-  version = "1.13";
+  version = "1.17";
 
   src = fetchurl {
     url = "https://github.com/samtools/samtools/releases/download/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-YWyi4FHMgAmh6cAc/Yx8r4twkW3f9m87dpFAeUZfjGA=";
+    sha256 = "sha256-Ot85C2KCGf1kCPFGAqTEqpDmPhizldrXIqtRlDiipyk";
   };
 
-  patches = [
-    # Pull upstream patch for ncurses-6.3 support
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/samtools/samtools/commit/396ef20eb0854d6b223c3223b60bb7efe42301f7.patch";
-      sha256 = "sha256-p0l9ymXK9nqL2w8EytbW+qeaI7dD86IQgIVxacBj838=";
-    })
-  ];
-
   # tests require `bgzip` from the htslib package
   nativeCheckInputs = [ htslib ];
 
