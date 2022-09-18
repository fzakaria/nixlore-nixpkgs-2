From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Fail test on autoload
Date: Sun, 18 Sep 2022 03:30:17 +0000
Message-ID: <191733.patch.87637d6cfdbd@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/87637d6cfdbd0f6b519ab2ed77bcaf2ec17e581f
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/tests/default.nix          | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index a98844500a6d..f6380aa5d016 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -224,25 +224,42 @@ rec {
   '';
 
   # nixpkgs should install optional packages in the opt folder
-  nvim_with_opt_plug = neovim.override {
-    extraName = "-with-opt-plug";
+  nvim_with_opt_plugin = neovim.override {
+    extraName = "-with-opt-plugin";
     configure.packages.plugins = with pkgs.vimPlugins; {
-      opt = [
+      start = [
         (dashboard-nvim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
       ];
     };
     configure.customRC = ''
+      " Load all autoloaded plugins
+      packloadall
+
+      " Try to run Dashboard, and throw if it succeeds
       try
         Dashboard
+        echo "Dashboard found, throwing error"
+        cquit 1
       catch /^Vim\%((\a\+)\)\=:E492/
         echo "Dashboard not found"
       endtry
+
+      " Load Dashboard as an optional
       packadd dashboard-nvim-unique-for-tests-please-dont-use-opt
+
+      " Try to run Dashboard again, and throw if it fails
+      try
+        Dashboard
+        echo "Dashboard found"
+      catch /^Vim\%((\a\+)\)\=:E492/
+        echo "Dashboard not found, throwing error"
+        cquit 1
+      endtry
     '';
   };
 
-  run_nvim_with_opt_plug = runTest nvim_with_opt_plug ''
+  run_nvim_with_opt_plugin = runTest nvim_with_opt_plugin ''
     export HOME=$TMPDIR
-    ${nvim_with_opt_plug}/bin/nvim -i NONE -c 'Dashboard'  +quit! -e
+    ${nvim_with_opt_plugin}/bin/nvim -i NONE +quit! -e
   '';
 })
