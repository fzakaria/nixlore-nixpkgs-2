From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins: add tests
Date: Mon, 22 Mar 2021 21:40:50 +0000
Message-ID: <117285.patch.a68fd98e5676@nixpkgs.nixlore.dev>
In-Reply-To: <117285@nixpkgs.nixlore.dev>
References: <117285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117285/commits/a68fd98e5676ea2112a4dd4b61bac7ff060c86db
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 9b0cae766e1c..955af42d56df 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -33,6 +33,7 @@
 , stylish-haskell
 , tabnine
 , vim
+, neovim
 , which
 , xkb-switch
 , ycmd
@@ -392,6 +393,17 @@ self: super: {
       substituteInPlace $out/bin/minimap_generator.sh \
         --replace "code-minimap" "${code-minimap}/bin/code-minimap"
     '';
+
+    # ${vim}/bin/vim -N -u NONE -i NONE -n -E -s -V1 +quit!;
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      echo "Hello world"
+      export HOME=$TMPDIR
+      echo $HOME
+      set -x
+      ${neovim}/bin/nvim -n -u NONE -i NONE -V1 -E --cmd "set rtp+=$out/share/vim-plugins/minimap-vim" --cmd "set loadplugins" -c "MinimapToggle"  +quit!
+    '';
   });
 
   ncm2 = super.ncm2.overrideAttrs (old: {
