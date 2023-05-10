From: =?utf-8?q?Jakub_Oko=C5=84ski?= <jakub@okonski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: update shortenPerlShebang example to use nativeBuildInputs
Date: Wed, 10 May 2023 16:37:26 +0000
Message-ID: <231112.patch.9948a0d6c961@nixpkgs.nixlore.dev>
In-Reply-To: <231112@nixpkgs.nixlore.dev>
References: <231112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231112/commits/9948a0d6c96171e26d8012bec9df79fbdc46581c
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/perl.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
index 91d3a091c0ae..c188e228112c 100644
--- a/doc/languages-frameworks/perl.section.md
+++ b/doc/languages-frameworks/perl.section.md
@@ -118,7 +118,7 @@ ImageExifTool = buildPerlPackage {
     hash = "sha256-vOhB/FwQMC8PPvdnjDvxRpU6jAZcC6GMQfc0AH4uwKg=";
   };
 
-  buildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;
+  nativeBuildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;
   postInstall = lib.optionalString stdenv.isDarwin ''
     shortenPerlShebang $out/bin/exiftool
   '';
