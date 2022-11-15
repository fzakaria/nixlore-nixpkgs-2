From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himalaya-vim: fix build
Date: Tue, 15 Nov 2022 22:30:45 +0000
Message-ID: <201387.patch.3e1c87be5127@nixpkgs.nixlore.dev>
In-Reply-To: <201387@nixpkgs.nixlore.dev>
References: <201387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201387/commits/3e1c87be5127ec98df73d9d69d907c1b508d3eaa
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim plugin moved out of himalaya repo since v0.6.0
https://github.com/soywod/himalaya/releases/tag/v0.6.0

and now is hosted at
https://git.sr.ht/~soywod/himalaya-vim

There doesn't seem to be a specific version attached to the vim
plugin so taking latest master commit and setting version to
himalaya version. Is there's some better way to do it?

Related PR that updated himalaya
https://github.com/NixOS/nixpkgs/pull/195582

ZHF: #199919
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 1bda4248de68..3722e9ba446e 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5,6 +5,7 @@
 , buildGoModule
 , buildVimPluginFrom2Nix
 , fetchFromGitHub
+, fetchFromSourcehut
 , fetchpatch
 , fetchurl
 , substituteAll
@@ -463,10 +464,17 @@ self: super: {
 
   himalaya-vim = buildVimPluginFrom2Nix {
     pname = "himalaya-vim";
-    inherit (himalaya) src version;
+    # vim plugin doesn't seem to have own version
+    # https://git.sr.ht/~soywod/himalaya-vim
+    inherit (himalaya) version;
+    src = fetchFromSourcehut {
+      repo = "himalaya-vim";
+      owner = "~soywod";
+      rev = "747ff2a6055839cb5b403b540883515af37b7117";
+      hash = "sha256-0WP9JoKN/A5bmnRjQJnquk3mRC7NEflUAdqki7+zqBU=";
+    };
     dependencies = with self; [ himalaya ];
     configurePhase = ''
-      cd vim
       substituteInPlace plugin/himalaya.vim \
         --replace 'if !executable("himalaya")' 'if v:false'
     '';
