From: =?utf-8?q?Corn=C3=A9_Dorrestijn?= <contact@corne.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] vimPlugins: Added warnings to overrides
Date: Sun, 24 Sep 2023 19:30:29 +0000
Message-ID: <257125.patch.3380fd993e44@nixpkgs.nixlore.dev>
In-Reply-To: <257125@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125/commits/3380fd993e44edd820865ab53bf9d34e653a7f3b
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2b51da29d661..e85a98b265ef 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -153,7 +153,7 @@ self: super: {
   };
 
   # The GitHub repository returns 404, which breaks the update script
-  bitbake-vim = buildVimPlugin {
+  bitbake-vim = lib.warn "The source repository doesn't exist anymore" buildVimPlugin {
     pname = "bitbake.vim";
     version = "2021-02-06";
     src = fetchFromGitHub {
@@ -166,7 +166,7 @@ self: super: {
   };
 
   # The GitHub repository returns 404, which breaks the update script
-  vim-pony = buildVimPluginFrom2Nix {
+  vim-pony = lib.warn "The source repository doesn't exist anymore" buildVimPlugin {
     pname = "vim-pony";
     version = "2018-07-27";
     src = fetchFromGitHub {
