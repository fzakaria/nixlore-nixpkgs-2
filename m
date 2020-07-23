From: "afreakk" <laderud@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnvim: icon support (GDK_PIXBUF_MODULE_FILE)
Date: Thu, 23 Jul 2020 15:46:04 +0000
Message-ID: <93706.patch.26f0d6120cb1@nixpkgs.nixlore.dev>
In-Reply-To: <93706@nixpkgs.nixlore.dev>
References: <93706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93706/commits/26f0d6120cb1ca61098bb9043e47fb6ac9446f81
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/gnvim/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
index e16fe8a8adc7..6dad61c850fe 100644
--- a/pkgs/applications/editors/neovim/gnvim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
@@ -1,4 +1,4 @@
-{ stdenv, gnvim-unwrapped, neovim, makeWrapper }:
+{ stdenv, gnvim-unwrapped, neovim, makeWrapper, librsvg }:
 
 stdenv.mkDerivation {
   pname = "gnvim";
@@ -14,6 +14,7 @@ stdenv.mkDerivation {
   '' else ''
     makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
       --prefix PATH : "${neovim}/bin" \
+      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
       --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
 
     mkdir -p "$out/share"
