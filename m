From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/37] haskell-language-server: retain old postInstall if any
Date: Mon, 14 Feb 2022 17:52:19 +0000
Message-ID: <160015.patch.a7c18f7a90b3@nixpkgs.nixlore.dev>
In-Reply-To: <160015@nixpkgs.nixlore.dev>
References: <160015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160015/commits/a7c18f7a90b3c97a90453c06e72ef558c858298a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/haskell-language-server/withWrapper.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index b55fd6aa6ba7..ff1f4323cead 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -22,6 +22,8 @@ let
       (haskell.lib.compose.overrideCabal (old: {
         enableSharedExecutables = dynamic;
         postInstall = ''
+          ${old.postInstall or ""}
+
           remove-references-to -t ${hsPkgs.ghc} $out/bin/haskell-language-server
           remove-references-to -t ${hsPkgs.shake.data} $out/bin/haskell-language-server
           remove-references-to -t ${hsPkgs.js-jquery.data} $out/bin/haskell-language-server
