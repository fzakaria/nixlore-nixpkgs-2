From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/37] haskell-language-server: fix reference logic
Date: Mon, 14 Feb 2022 17:52:23 +0000
Message-ID: <160015.patch.a386d540d8db@nixpkgs.nixlore.dev>
In-Reply-To: <160015@nixpkgs.nixlore.dev>
References: <160015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160015/commits/a386d540d8db6fd4a611279f1d440ebaee4f3510
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we are linking dynamically, it's practically no use removing
references, as we depend on GHC either way via linking.

I've also elected to keep the references to the data outputs in all
cases — they are a bit arcane (there's no easy way to tell they
definitely are not necessary) and don't contribute too much to the
overall closure size.
---
 .../tools/haskell/haskell-language-server/withWrapper.nix   | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index 511412ef155c..8c8f016510f2 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -21,14 +21,10 @@ let
     lib.pipe hsPkgs.haskell-language-server ([
       (haskell.lib.compose.overrideCabal (old: {
         enableSharedExecutables = dynamic;
-        postInstall = ''
+        ${if !dynamic then "postInstall" else null} = ''
           ${old.postInstall or ""}
 
           remove-references-to -t ${hsPkgs.ghc} $out/bin/haskell-language-server
-          remove-references-to -t ${hsPkgs.shake.data} $out/bin/haskell-language-server
-          remove-references-to -t ${hsPkgs.js-jquery.data} $out/bin/haskell-language-server
-          remove-references-to -t ${hsPkgs.js-dgtable.data} $out/bin/haskell-language-server
-          remove-references-to -t ${hsPkgs.js-flot.data} $out/bin/haskell-language-server
         '';
       }))
       ((if dynamic then enableCabalFlag else disableCabalFlag) "dynamic")
