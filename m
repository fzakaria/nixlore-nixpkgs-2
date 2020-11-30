From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/builders/packages/xorg: Fix pasto.
Date: Mon, 30 Nov 2020 19:29:58 +0000
Message-ID: <105481.patch.65fe2546b765@nixpkgs.nixlore.dev>
In-Reply-To: <105481@nixpkgs.nixlore.dev>
References: <105481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105481/commits/65fe2546b765c19283a44f892d5c38d88d7db00f
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did double-check that the fixed version does what we would want. In
either case, the katamari script is mostly of historical value, and
there's nothing to change in pkgs.
---
 doc/builders/packages/xorg.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/packages/xorg.section.md b/doc/builders/packages/xorg.section.md
index 4e49450f43e7..92df9e5464a3 100644
--- a/doc/builders/packages/xorg.section.md
+++ b/doc/builders/packages/xorg.section.md
@@ -8,7 +8,7 @@ X.org upstream releases used to include [katamari](https://en.wiktionary.org/wik
 
 ```sh
 export release="X11R7.7"
-export url="mirror://xorg/X11R7.4/src/everything/"
+export url="mirror://xorg/$release/src/everything/"
 cat $(PRINT_PATH=1 nix-prefetch-url $url | tail -n 1) \
   | perl -e 'while (<>) { if (/(href|HREF)="([^"]*.bz2)"/) { print "$ENV{'url'}$2\n"; }; }' \
   | sort > "tarballs-$release.list"
