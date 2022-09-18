From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] See if this somehow fixes autochecks
Date: Sun, 18 Sep 2022 03:30:19 +0000
Message-ID: <191733.patch.6f9683d5b854@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/6f9683d5b854a2e9d48222c5d2220b64b5cc300e
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 85fc1c0031ed..660a86903555 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -226,7 +226,7 @@ rec {
   # nixpkgs should install optional packages in the opt folder
   nvim_with_opt_plugin = neovim.override {
     extraName = "-with-opt-plugin";
-    configure.packages.plugins = with pkgs.vimPlugins; {
+    configure.packages.opt-plugins = with pkgs.vimPlugins; {
       opt = [
         (dashboard-nvim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
       ];
