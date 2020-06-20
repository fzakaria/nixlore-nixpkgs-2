From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim_configurable: fix error of gvim when guiSupport is disabled
Date: Sat, 20 Jun 2020 09:06:09 +0000
Message-ID: <91150.patch.ffeb13fbd00a@nixpkgs.nixlore.dev>
In-Reply-To: <91150@nixpkgs.nixlore.dev>
References: <91150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91150/commits/ffeb13fbd00a8201068edb6c179a85c3e3fd06cd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if `guiSupport` is either `gtk3` or `gtk2`, then gvim shouldn't be
patchelf'ed.
---
 pkgs/applications/editors/vim/configurable.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index 83c8533f5cdf..7dd861ed03cf 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -156,8 +156,7 @@ in stdenv.mkDerivation rec {
   '' + stdenv.lib.optionalString stdenv.isLinux ''
     patchelf --set-rpath \
       "$(patchelf --print-rpath $out/bin/vim):${stdenv.lib.makeLibraryPath buildInputs}" \
-      "$out"/bin/{vim,gvim}
-
+      "$out"/bin/vim ${stdenv.lib.optionalString (guiSupport == "gtk2" || guiSupport == "gtk3") "$out/bin/gvim"}
     ln -sfn '${nixosRuntimepath}' "$out"/share/vim/vimrc
   '' + stdenv.lib.optionalString wrapPythonDrv ''
     wrapProgram "$out/bin/vim" --prefix PATH : "${python}/bin"
