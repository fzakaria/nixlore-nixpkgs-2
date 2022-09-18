From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Test plugin before packadd
Date: Sun, 18 Sep 2022 03:30:16 +0000
Message-ID: <191733.patch.b3157df65b35@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/b3157df65b359629cea962d6da478bf132dbbec8
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 1f55caaa4b83..a98844500a6d 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -228,17 +228,21 @@ rec {
     extraName = "-with-opt-plug";
     configure.packages.plugins = with pkgs.vimPlugins; {
       opt = [
-        (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
+        (dashboard-nvim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
       ];
     };
     configure.customRC = ''
-      packadd base16-vim-unique-for-tests-please-dont-use-opt
-      color base16-tomorrow-night
+      try
+        Dashboard
+      catch /^Vim\%((\a\+)\)\=:E492/
+        echo "Dashboard not found"
+      endtry
+      packadd dashboard-nvim-unique-for-tests-please-dont-use-opt
     '';
   };
 
   run_nvim_with_opt_plug = runTest nvim_with_opt_plug ''
     export HOME=$TMPDIR
-    ${nvim_with_opt_plug}/bin/nvim -i NONE -c 'color base16-tomorrow-night'  +quit! -e
+    ${nvim_with_opt_plug}/bin/nvim -i NONE -c 'Dashboard'  +quit! -e
   '';
 })
