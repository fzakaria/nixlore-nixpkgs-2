From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] source-han-*: install instead of ln libreoffice doesn't work with fonts symlink
Date: Tue, 28 Sep 2021 17:27:37 +0000
Message-ID: <139789.patch.3b0afe2ee4ea@nixpkgs.nixlore.dev>
In-Reply-To: <139789@nixpkgs.nixlore.dev>
References: <139789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139789/commits/3b0afe2ee4ea98818c214b82f246dfe8547182f2
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-han/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/source-han/default.nix b/pkgs/data/fonts/source-han/default.nix
index 28ec08f63b6d..7b6bef0198da 100644
--- a/pkgs/data/fonts/source-han/default.nix
+++ b/pkgs/data/fonts/source-han/default.nix
@@ -19,8 +19,7 @@ let
     version = lib.removeSuffix "R" rev;
 
     buildCommand = ''
-      mkdir -p $out/share/fonts/opentype/source-han-${family}
-      ln -s ${ttc} $out/share/fonts/opentype/source-han-${family}/SourceHan${Family}.ttc
+      install -m444 -Dt $out/share/fonts/opentype/source-han-${family} ${ttc}
     '';
 
     meta = {
