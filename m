From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.telescope-fzy-native-nvim: build libraries instead of using precompiled ones
Date: Thu, 10 Dec 2020 19:58:22 +0000
Message-ID: <106592.patch.977be54aecd4@nixpkgs.nixlore.dev>
In-Reply-To: <106592@nixpkgs.nixlore.dev>
References: <106592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106592/commits/977be54aecd46f19d28799f577bc23f3c5a1d242
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 17d5dd925eb2..477e6bc9ec04 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, python, cmake, meson, vim, ruby
+, python, gnumake, cmake, gcc, meson, vim, ruby
 , which, fetchFromGitHub, fetchgit, fetchurl, fetchzip, fetchpatch
 , llvmPackages, rustPlatform, buildGoModule
 , pkgconfig, curl, openssl, libgit2, libiconv
@@ -579,6 +579,20 @@ self: super: {
     dependencies = with super; [ bclose-vim ];
   });
 
+  telescope-fzy-native-nvim = super.telescope-fzy-native-nvim.overrideAttrs(old: {
+    # it already contains precompiled libraries
+    # rm them and build our own
+    preFixup = ''
+      cd deps/fzy-lua-native
+      rm -rf static/*
+      ${gnumake}/bin/make
+      '';
+
+    buildInputs = [ gcc ];
+
+    meta.platforms = stdenv.lib.platforms.all;
+  });
+
   vim-stylish-haskell = super.vim-stylish-haskell.overrideAttrs (old: {
     postPatch = old.postPatch or "" + ''
       substituteInPlace ftplugin/haskell/stylish-haskell.vim --replace \
