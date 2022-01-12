From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter.withPlugins: fix for macOS
Date: Wed, 12 Jan 2022 17:44:56 +0000
Message-ID: <154786.patch.2cac247fc0c3@nixpkgs.nixlore.dev>
In-Reply-To: <154786@nixpkgs.nixlore.dev>
References: <154786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154786/commits/2cac247fc0c33ab84f8f6a3a2f0436a18a4cb77a
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS shared library extension is .dylib, but upstream assumes .so
extension, so when users install nvim-treesitter.withPlugins which
already includes compiled parsers, nvim-treesitter looks for .so
files, and fails to find them on macOS resulting in compiling them
again in $HOME/.local/share/nvim/site/parser with .so extension.
---
 pkgs/misc/vim-plugins/overrides.nix           |  9 +--
 .../patches/nvim-treesitter/macos-dyld.patch  | 60 +++++++++++++++++++
 2 files changed, 65 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/misc/vim-plugins/patches/nvim-treesitter/macos-dyld.patch

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 1f210717c0bc..666c5f57e494 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -499,11 +499,12 @@ self: super: {
   # or for all grammars:
   # pkgs.vimPlugins.nvim-treesitter.withPlugins (_: tree-sitter.allGrammars)
   nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {
-    passthru.withPlugins =
-      grammarFn: self.nvim-treesitter.overrideAttrs (_: {
+    passthru.withPlugins = grammarFn:
+      self.nvim-treesitter.overrideAttrs (_: {
+        patches = lib.optional stdenv.isDarwin
+          ./patches/nvim-treesitter/macos-dyld.patch;
         postPatch =
-          let
-            grammars = tree-sitter.withPlugins grammarFn;
+          let grammars = tree-sitter.withPlugins grammarFn;
           in
           ''
             rm -r parser
diff --git a/pkgs/misc/vim-plugins/patches/nvim-treesitter/macos-dyld.patch b/pkgs/misc/vim-plugins/patches/nvim-treesitter/macos-dyld.patch
new file mode 100644
index 000000000000..328b6461ffeb
--- /dev/null
+++ b/pkgs/misc/vim-plugins/patches/nvim-treesitter/macos-dyld.patch
@@ -0,0 +1,60 @@
+Following patch makes nvim-treesitter look for tree-sittter parsers suffixed
+with .dylib instead of .so, which is how it's on Darwin
+
+diff --git a/lua/nvim-treesitter/health.lua b/lua/nvim-treesitter/health.lua
+index 996a87f..4f71512 100644
+--- a/lua/nvim-treesitter/health.lua
++++ b/lua/nvim-treesitter/health.lua
+@@ -117,7 +117,7 @@ function M.check()
+   -- Parser installation checks
+   local parser_installation = { "Parser/Features H L F I J" }
+   for _, parser_name in pairs(info.installed_parsers()) do
+-    local installed = #api.nvim_get_runtime_file("parser/" .. parser_name .. ".so", false)
++    local installed = #api.nvim_get_runtime_file("parser/" .. parser_name .. ".dylib", false)
+ 
+     -- Only append information about installed parsers
+     if installed >= 1 then
+diff --git a/lua/nvim-treesitter/info.lua b/lua/nvim-treesitter/info.lua
+index ed5a90b..8dc7078 100644
+--- a/lua/nvim-treesitter/info.lua
++++ b/lua/nvim-treesitter/info.lua
+@@ -15,7 +15,7 @@ local function install_info()
+   local parser_list = parsers.available_parsers()
+   table.sort(parser_list)
+   for _, ft in pairs(parser_list) do
+-    local is_installed = #api.nvim_get_runtime_file("parser/" .. ft .. ".so", false) > 0
++    local is_installed = #api.nvim_get_runtime_file("parser/" .. ft .. ".dylib", false) > 0
+     api.nvim_out_write(ft .. string.rep(" ", max_len - #ft + 1))
+     if is_installed then
+       api.nvim_out_write "[✓] installed\n"
+diff --git a/lua/nvim-treesitter/install.lua b/lua/nvim-treesitter/install.lua
+index 5362c86..f0faa7f 100644
+--- a/lua/nvim-treesitter/install.lua
++++ b/lua/nvim-treesitter/install.lua
+@@ -86,7 +86,7 @@ local function get_installed_revision(lang)
+ end
+ 
+ local function is_installed(lang)
+-  return #api.nvim_get_runtime_file("parser/" .. lang .. ".so", false) > 0
++  return #api.nvim_get_runtime_file("parser/" .. lang .. ".dylib", false) > 0
+ end
+ 
+ local function needs_update(lang)
+@@ -244,7 +244,7 @@ local function run_install(cache_folder, install_folder, lang, repo, with_sync,
+     local repo_location = string.gsub(repo.location or project_name, "/", path_sep)
+     compile_location = cache_folder .. path_sep .. repo_location
+   end
+-  local parser_lib_name = install_folder .. path_sep .. lang .. ".so"
++  local parser_lib_name = install_folder .. path_sep .. lang .. ".dylib"
+ 
+   generate_from_grammar = repo.requires_generate_from_grammar or generate_from_grammar
+ 
+@@ -485,7 +485,7 @@ function M.uninstall(...)
+         return api.nvim_err_writeln(err)
+       end
+ 
+-      local parser_lib = install_dir .. path_sep .. lang .. ".so"
++      local parser_lib = install_dir .. path_sep .. lang .. ".dylib"
+ 
+       local command_list = {
+         shell.select_rm_file_cmd(parser_lib, "Uninstalling parser for " .. lang),
