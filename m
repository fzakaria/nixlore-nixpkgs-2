From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Make requiredPluginsForPackage mappings explicit
Date: Sun, 18 Sep 2022 03:30:12 +0000
Message-ID: <191733.patch.6cfa920ab2da@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/6cfa920ab2da563e7e27bc871852d833d472201d
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/vim-utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
index c80dcb80949a..c87bcabbc77f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -421,7 +421,7 @@ rec {
 
   # figures out which python dependencies etc. is needed for one vim package
   requiredPluginsForPackage = { start ? [], opt ? []}:
-    start ++ opt;
+    (map (p: { plugin = p; optional = false; }) start) ++ (map (p: { plugin = p; optional = true; }) opt);
 
   toVimPlugin = drv:
     drv.overrideAttrs(oldAttrs: {
