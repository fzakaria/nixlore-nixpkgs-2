From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakoune: Remove no-op `if`/`else`
Date: Wed, 14 Jun 2023 23:03:43 +0000
Message-ID: <237843.patch.625e6657c1ee@nixpkgs.nixlore.dev>
In-Reply-To: <237843@nixpkgs.nixlore.dev>
References: <237843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237843/commits/625e6657c1ee66c52ea966b12808fe129d0486b3
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably copy/pasted from `maintainers/scripts/pluginupdate.py`.
---
 pkgs/applications/editors/kakoune/plugins/update.py | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/update.py b/pkgs/applications/editors/kakoune/plugins/update.py
index ab5aa9242839..5ce54c834f08 100755
--- a/pkgs/applications/editors/kakoune/plugins/update.py
+++ b/pkgs/applications/editors/kakoune/plugins/update.py
@@ -55,11 +55,6 @@ packages = ( self:
 {"""
             )
             for pluginDesc, plugin in sorted_plugins:
-                if plugin.has_submodules:
-                    submodule_attr = "\n      fetchSubmodules = true;"
-                else:
-                    submodule_attr = ""
-
                 f.write(
                     f"""
   {plugin.normalized_name} = buildKakounePluginFrom2Nix {{
