From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added lua-plugin-names
Date: Thu, 17 Feb 2022 16:44:16 +0000
Message-ID: <160484.patch.5666f6bc9fb1@nixpkgs.nixlore.dev>
In-Reply-To: <160484@nixpkgs.nixlore.dev>
References: <160484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160484/commits/5666f6bc9fb15431f17ecaf33397d19df4786410
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plan is to check for rockspec in store path, if yes, call luarocks2nix
to get dependencies

TODO need to fix luarocks-nix to work with local rockspecs

luarocks-nix: bumped version

cleanup

./pkgs/misc/vim-plugins/update.py --proc=10 --debug DEBUG --input-names ./pkgs/misc/vim-plugins/lua-plugin-names

TODO run luarocks on store path instead

1 plugins were checked
Checking for rockspec
TOTO
Found a rockspec !
/nix/store/a1ph5kd6gjzgy8vvpvzbnlaha9i4khvd-4a2d30f5fb77750c7a42be9bb58a9cc2c6c7f31d.tar.gz/gitsigns.nvim-scm-1.rockspec
ran cmd: ['luarocks', 'nix', 'gitsigns.nvim']
can't find suitable rock gitsigns.nvim

adding file

wip
---
 maintainers/scripts/pluginupdate.py           | 38 +++++----
 maintainers/scripts/update-luarocks-packages  |  6 +-
 maintainers/scripts/update-luarocks-shell.nix |  3 +-
 nvim-generated.nix                            |  5 ++
 .../editors/vim/plugins/overrides.nix         | 16 ++++
 .../editors/vim/plugins/update-shell.nix      |  1 +
 .../editors/vim/plugins/update.py             | 78 +++++++++++++++----
 7 files changed, 112 insertions(+), 35 deletions(-)
 create mode 100644 nvim-generated.nix

diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
index 017e3ac758ac..07b22d74e132 100644
--- a/maintainers/scripts/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate.py
@@ -125,7 +125,7 @@ class Repo:
 
     def prefetch(self, ref: Optional[str]) -> str:
         loaded = self._prefetch(ref)
-        return loaded["sha256"]
+        return loaded["sha256"], loaded["sha256"]
 
     def as_nix(self, plugin: "Plugin") -> str:
         return f'''fetchgit {{
@@ -199,18 +199,21 @@ class RepoGitHub(Repo):
             self.redirect[old_plugin] = new_plugin
 
 
-    def prefetch(self, commit: str) -> str:
-        if self.has_submodules():
-            sha256 = super().prefetch(commit)
-        else:
-            sha256 = self.prefetch_github(commit)
-        return sha256
+    def prefetch(self, commit: str) -> Tuple[str, str]:
+        '''Returns (store path, sha)'''
+        plugin_path, sha256 = super().prefetch(commit) if self.has_submodules() else self.prefetch_github(commit)
+        return plugin_path, sha256
 
-    def prefetch_github(self, ref: str) -> str:
-        data = subprocess.check_output(
-            ["nix-prefetch-url", "--unpack", self.url(f"archive/{ref}.tar.gz")]
-        )
-        return data.strip().decode("utf-8")
+    def prefetch_github(self, ref: str) -> Tuple[str, str]:
+        cmd = ["nix-prefetch-url", "--unpack", self.url(f"archive/{ref}.tar.gz"), '--print-path']
+        data = subprocess.check_output(cmd)
+        # return data.strip().decode("utf-8")
+        data = data.strip().decode("utf-8").splitlines()
+        print("DATA")
+        print(data)
+        print("line 0: ", data[0])
+        print("line 1: ", data[1])
+        return data[1], data[0]
 
     def as_nix(self, plugin: "Plugin") -> str:
         if plugin.has_submodules:
@@ -247,6 +250,7 @@ class Plugin:
         commit: str,
         has_submodules: bool,
         sha256: str,
+        store_path: str,
         date: Optional[datetime] = None,
     ) -> None:
         self.name = name
@@ -254,6 +258,7 @@ class Plugin:
         self.has_submodules = has_submodules
         self.sha256 = sha256
         self.date = date
+        self.store_path = store_path
 
     @property
     def normalized_name(self) -> str:
@@ -368,6 +373,7 @@ class Editor:
             "--out",
             "-o",
             dest="outfile",
+            type=Path,
             default=self.default_out,
             help="Filename to save generated nix code",
         )
@@ -423,7 +429,7 @@ def get_current_plugins(editor: Editor) -> List[Plugin]:
     data = json.loads(out)
     plugins = []
     for name, attr in data.items():
-        p = Plugin(name, attr["rev"], attr["submodules"], attr["sha256"])
+        p = Plugin(name, attr["rev"], attr["submodules"], attr["sha256"], attr["store_path"])
         plugins.append(p)
     return plugins
 
@@ -446,10 +452,10 @@ def prefetch_plugin(
 
     has_submodules = repo.has_submodules()
     print(f"prefetch {name}")
-    sha256 = repo.prefetch(commit)
+    plugin_path, sha256 = repo.prefetch(commit)
 
     return (
-        Plugin(name, commit, has_submodules, sha256, date=date),
+        Plugin(name, commit, has_submodules, sha256, store_path=plugin_path, date=date),
         repo.redirect,
     )
 
@@ -552,6 +558,7 @@ class Cache:
             for attr in data.values():
                 p = Plugin(
                     attr["name"], attr["commit"], attr["has_submodules"], attr["sha256"]
+                    , attr.get("store_path")
                 )
                 downloads[attr["commit"]] = p
         return downloads
@@ -622,6 +629,7 @@ def rewrite_input(
 
 
 def commit(repo: git.Repo, message: str, files: List[Path]) -> None:
+    log.debug("Updating git index")
     repo.index.add([str(f.resolve()) for f in files])
 
     if repo.index.diff("HEAD"):
diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
index 73a233c5f103..fd11cdc47341 100755
--- a/maintainers/scripts/update-luarocks-packages
+++ b/maintainers/scripts/update-luarocks-packages
@@ -2,11 +2,11 @@
 #!nix-shell update-luarocks-shell.nix -i python3
 
 # format:
-# $ nix run nixpkgs.python3Packages.black -c black update.py
+# $ nix run nixpkgs#python3Packages.black -c black update.py
 # type-check:
-# $ nix run nixpkgs.python3Packages.mypy -c mypy update.py
+# $ nix run nixpkgs#python3Packages.mypy -c mypy update.py
 # linted:
-# $ nix run nixpkgs.python3Packages.flake8 -c flake8 --ignore E501,E265,E402 update.py
+# $ nix run nixpkgs#python3Packages.flake8 -c flake8 --ignore E501,E265,E402 update.py
 
 import inspect
 import os
diff --git a/maintainers/scripts/update-luarocks-shell.nix b/maintainers/scripts/update-luarocks-shell.nix
index a58674fca8d3..590f080bc205 100644
--- a/maintainers/scripts/update-luarocks-shell.nix
+++ b/maintainers/scripts/update-luarocks-shell.nix
@@ -1,5 +1,4 @@
-{ nixpkgs ? import ../.. { }
-}:
+{ nixpkgs ? import ../.. { } }:
 with nixpkgs;
 let
   pyEnv = python3.withPackages(ps: [ ps.GitPython ]);
diff --git a/nvim-generated.nix b/nvim-generated.nix
new file mode 100644
index 000000000000..9984d0e06dce
--- /dev/null
+++ b/nvim-generated.nix
@@ -0,0 +1,5 @@
+# This file has been generated by ./pkgs/misc/vim-plugins/update.py. Do not edit!
+{ lib, buildVimPluginFrom2Nix, fetchFromGitHub, fetchgit }:
+
+final: prev:
+{
\ No newline at end of file
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 8b55c1706939..a6712488d780 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -105,6 +105,22 @@
 , luaPackages
 }:
 
+let
+  # get most settings from
+  buildNeovimPlugin = luaDrv:
+
+    # toVimPlugin to add doc generation
+    # pkgs.vimUtils.vimGenDocHook
+
+    luaDrv.overrideAttrs(oa: {
+      preInstall=''
+        echo "$PWD"
+        ls -l
+        cp -r . $out
+        '';
+    });
+in
+
 self: super: {
 
   clang_complete = super.clang_complete.overrideAttrs (old: {
diff --git a/pkgs/applications/editors/vim/plugins/update-shell.nix b/pkgs/applications/editors/vim/plugins/update-shell.nix
index 52a9e741af21..6d1ef33f26c3 100644
--- a/pkgs/applications/editors/vim/plugins/update-shell.nix
+++ b/pkgs/applications/editors/vim/plugins/update-shell.nix
@@ -12,5 +12,6 @@ mkShell {
     pyEnv
     nix
     nix-prefetch-scripts
+    lua5_1.pkgs.luarocks-nix
   ];
 }
diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
index ad1c38cb375f..cdc0ad7c5713 100755
--- a/pkgs/applications/editors/vim/plugins/update.py
+++ b/pkgs/applications/editors/vim/plugins/update.py
@@ -22,11 +22,17 @@ import os
 import sys
 import logging
 import textwrap
+import glob
+import subprocess
 from typing import List, Tuple
 from pathlib import Path
 
 log = logging.getLogger()
-log.addHandler(logging.StreamHandler())
+
+sh = logging.StreamHandler()
+formatter = logging.Formatter('%(name)s:%(levelname)s: %(message)s')
+sh.setFormatter(formatter)
+log.addHandler(sh)
 
 # Import plugin update library from maintainers/scripts/pluginupdate.py
 ROOT = Path(os.path.dirname(os.path.abspath(inspect.getfile(inspect.currentframe()))))
@@ -54,6 +60,40 @@ HEADER = (
     "# This file has been generated by ./pkgs/applications/editors/vim/plugins/update.py. Do not edit!"
 )
 
+def get_dependencies(plugin, rockspec):
+    '''loads dependencies from luarocks'''
+    # call luarocks
+    cmd = [ "luarocks", "nix", plugin.name ]
+    print ("ran cmd:", cmd)
+    print ("plugin:", plugin)
+    out = subprocess.check_output(cmd).decode()
+    print (out)
+    content = '''
+        {plugin.normalized_name} = let
+        '''
+    content += f"luaDrv = {out}"
+    content += '''
+        in buildVimPluginFrom2Nix {{
+            pname = "{plugin.name}";
+            version = "{luaDrv.version}";
+            src = {src_nix};
+            inherit (luaDrv) meta buildInputs;
+        }};
+
+    '''
+    return content
+
+def look_for_rockspec(store_path: str) -> Tuple[bool, str]:
+    # TODO check for a rockspec
+    print("Checking for rockspec")
+    for result in glob.glob(store_path + "/*.rockspec"):
+        log.info("TOTO")
+        print("Found a rockspec ! ")
+        print(result)
+        return True, result
+        # TODO call luarocks-nix on it
+    return False, ""
+
 
 class VimEditor(pluginupdate.Editor):
     def generate_nix(self, plugins: List[Tuple[pluginupdate.PluginDesc, pluginupdate.Plugin]], outfile: str):
@@ -68,23 +108,31 @@ class VimEditor(pluginupdate.Editor):
                 {"""
             ))
             for pdesc, plugin in sorted_plugins:
-
-                repo = pdesc.repo
-                src_nix = repo.as_nix(plugin)
-                f.write(
-                    f"""
-  {plugin.normalized_name} = buildVimPluginFrom2Nix {{
-    pname = "{plugin.name}";
-    version = "{plugin.version}";
-    src = {src_nix};
-    meta.homepage = "{repo.uri}";
-  }};
-"""
-                )
+                content = self.plugin2nix(pdesc, plugin)
+                f.write(content)
             f.write("\n}\n")
         print(f"updated {outfile}")
 
-
+    def plugin2nix(self, pdesc: pluginupdate.PluginDesc, plugin: pluginupdate.Plugin) -> str:
+
+        repo = pdesc.repo
+        has_rockspec, rockspec_path = look_for_rockspec(plugin.store_path)
+
+        content = ""
+        src_nix = repo.as_nix(plugin)
+        if has_rockspec:
+            content = get_dependencies(plugin, rockspec_path)
+        else:
+            # TODO the meta page could also be fetched from a rockspec
+            content = """
+{plugin.normalized_name} = buildVimPluginFrom2Nix {{
+pname = "{plugin.name}";
+version = "{plugin.version}";
+src = {src_nix};
+meta.homepage = "{repo.uri}";
+}};
+"""
+        return content.format(plugin=plugin, src_nix = src_nix, repo=repo)
 
 def main():
     editor = VimEditor("vim", ROOT, GET_PLUGINS)
