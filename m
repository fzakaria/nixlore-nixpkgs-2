From: "Mango The Fourth" <40720523+MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] supersandros suggestion to not pass name put pname and versoin only to the derivation
Date: Sun, 02 Oct 2022 13:27:01 +0000
Message-ID: <194065.patch.3b1720d65414@nixpkgs.nixlore.dev>
In-Reply-To: <194065@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065/commits/3b1720d654145ae25191553342ef280b1ffcf0d4
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index 5984c4e849b3..2c3d0eb4429c 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -23,7 +23,8 @@ rec {
     ...
   }:
     let drv = stdenv.mkDerivation (attrs // {
-      name = "${namePrefix}${pname}-${version}";
+      pname = "${namePrefix}${pname};
+      inherit version;
       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
 
       installPhase = ''
