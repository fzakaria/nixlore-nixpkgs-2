From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPluginsUpdater: add missing nix-prefetch-git dependency
Date: Wed, 04 Oct 2023 14:21:41 +0000
Message-ID: <259005.patch.51d85de631b7@nixpkgs.nixlore.dev>
In-Reply-To: <259005@nixpkgs.nixlore.dev>
References: <259005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259005/commits/51d85de631b78ff8b71a855d30d1531a0ceb330b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/updater.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/updater.nix b/pkgs/applications/editors/vim/plugins/updater.nix
index e82650a040f2..d17247b3f8af 100644
--- a/pkgs/applications/editors/vim/plugins/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/updater.nix
@@ -3,6 +3,7 @@
 , makeWrapper
 , python3Packages
 , lib
+, nix-prefetch-git
 
 # optional
 , vimPlugins
@@ -38,7 +39,7 @@ buildPythonApplication {
     cp ${../../../../../maintainers/scripts/pluginupdate.py} $out/lib/pluginupdate.py
 
     # wrap python scripts
-    makeWrapperArgs+=( --prefix PATH : "${lib.makeBinPath [ nix my_neovim ]}" --prefix PYTHONPATH : "$out/lib" )
+    makeWrapperArgs+=( --prefix PATH : "${lib.makeBinPath [ nix nix-prefetch-git my_neovim ]}" --prefix PYTHONPATH : "$out/lib" )
     wrapPythonPrograms
   '';
 
