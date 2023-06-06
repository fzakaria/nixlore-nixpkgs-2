From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_vim-full:_configurable.nix_=E2=86=92_full.nix?=
Date: Tue, 06 Jun 2023 17:27:22 +0000
Message-ID: <236315.patch.013cd176ff90@nixpkgs.nixlore.dev>
In-Reply-To: <236315@nixpkgs.nixlore.dev>
References: <236315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236315/commits/013cd176ff901e75439d45abce7137f87b15c10b
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reflects the name change from `vim_configurable` to `vim-full`.
---
 .../applications/editors/vim/configurable.nix | 187 ------------------
 pkgs/applications/editors/vim/full.nix        | 187 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 188 insertions(+), 188 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/configurable.nix
 create mode 100644 pkgs/applications/editors/vim/full.nix

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
deleted file mode 100644
index dc361d8e8807..000000000000
--- a/pkgs/applications/editors/vim/configurable.nix
+++ /dev/null
@@ -1,187 +0,0 @@
-{ source ? "default", callPackage, lib, stdenv, ncurses, pkg-config, gettext
-, writeText, config, glib, gtk2-x11, gtk3-x11, lua, python3, perl, tcl, ruby
-, libX11, libXext, libSM, libXpm, libXt, libXaw, libXau, libXmu
-, libICE
-, vimPlugins
-, makeWrapper
-, wrapGAppsHook
-, runtimeShell
-
-# apple frameworks
-, CoreServices, CoreData, Cocoa, Foundation, libobjc
-
-, features          ? "huge" # One of tiny, small, normal, big or huge
-, wrapPythonDrv     ? false
-, guiSupport        ? config.vim.gui or (if stdenv.isDarwin then "gtk2" else "gtk3")
-, luaSupport        ? config.vim.lua or true
-, perlSupport       ? config.vim.perl or false      # Perl interpreter
-, pythonSupport     ? config.vim.python or true     # Python interpreter
-, rubySupport       ? config.vim.ruby or true       # Ruby interpreter
-, nlsSupport        ? config.vim.nls or false       # Enable NLS (gettext())
-, tclSupport        ? config.vim.tcl or false       # Include Tcl interpreter
-, multibyteSupport  ? config.vim.multibyte or false # Enable multibyte editing support
-, cscopeSupport     ? config.vim.cscope or true     # Enable cscope interface
-, netbeansSupport   ? config.netbeans or true       # Enable NetBeans integration support.
-, ximSupport        ? config.vim.xim or true        # less than 15KB, needed for deadkeys
-, darwinSupport     ? config.vim.darwin or false    # Enable Darwin support
-, ftNixSupport      ? config.vim.ftNix or true      # Add nix indentation support from vim-nix (not needed for basic syntax highlighting)
-}:
-
-
-let
-  nixosRuntimepath = writeText "nixos-vimrc" ''
-    set nocompatible
-    syntax on
-
-    function! NixosPluginPath()
-      let seen = {}
-      for p in reverse(split($NIX_PROFILES))
-        for d in split(glob(p . '/share/vim-plugins/*'))
-          let pluginname = substitute(d, ".*/", "", "")
-          if !has_key(seen, pluginname)
-            exec 'set runtimepath^='.d
-            let after = d."/after"
-            if isdirectory(after)
-              exec 'set runtimepath^='.after
-            endif
-            let seen[pluginname] = 1
-          endif
-        endfor
-      endfor
-    endfunction
-
-    execute NixosPluginPath()
-
-    if filereadable("/etc/vimrc")
-      source /etc/vimrc
-    elseif filereadable("/etc/vim/vimrc")
-      source /etc/vim/vimrc
-    endif
-  '';
-
-  common = callPackage ./common.nix {};
-
-in stdenv.mkDerivation {
-
-  pname = "vim-full";
-
-  inherit (common) version postPatch hardeningDisable enableParallelBuilding meta;
-
-  src = builtins.getAttr source {
-    default = common.src; # latest release
-  };
-
-  patches = [ ./cflags-prune.diff ];
-
-  configureFlags = [
-    "--with-features=${features}"
-    "--disable-xsmp"              # XSMP session management
-    "--disable-xsmp_interact"     # XSMP interaction
-    "--disable-workshop"          # Sun Visual Workshop support
-    "--disable-sniff"             # Sniff interface
-    "--disable-hangulinput"       # Hangul input support
-    "--disable-fontset"           # X fontset output support
-    "--disable-acl"               # ACL support
-    "--disable-gpm"               # GPM (Linux mouse daemon)
-    "--disable-mzschemeinterp"
-    "--disable-gtk_check"
-    "--disable-gtk2_check"
-    "--disable-gnome_check"
-    "--disable-motif_check"
-    "--disable-athena_check"
-    "--disable-nextaf_check"
-    "--disable-carbon_check"
-    "--disable-gtktest"
-  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "vim_cv_toupper_broken=no"
-    "--with-tlib=ncurses"
-    "vim_cv_terminfo=yes"
-    "vim_cv_tgetent=zero" # it does on native anyway
-    "vim_cv_tty_group=tty"
-    "vim_cv_tty_mode=0660"
-    "vim_cv_getcwd_broken=no"
-    "vim_cv_stat_ignores_slash=yes"
-    "vim_cv_memmove_handles_overlap=yes"
-  ]
-    ++ lib.optional (guiSupport == "gtk2" || guiSupport == "gtk3") "--enable-gui=${guiSupport}"
-  ++ lib.optional stdenv.isDarwin
-     (if darwinSupport then "--enable-darwin" else "--disable-darwin")
-  ++ lib.optionals luaSupport [
-    "--with-lua-prefix=${lua}"
-    "--enable-luainterp"
-  ] ++ lib.optionals lua.pkgs.isLuaJIT [
-    "--with-luajit"
-  ]
-  ++ lib.optionals pythonSupport [
-    "--enable-python3interp=yes"
-    "--with-python3-config-dir=${python3}/lib"
-    # Disables Python 2
-    "--disable-pythoninterp"
-  ]
-  ++ lib.optional nlsSupport          "--enable-nls"
-  ++ lib.optional perlSupport         "--enable-perlinterp"
-  ++ lib.optional rubySupport         "--enable-rubyinterp"
-  ++ lib.optional tclSupport          "--enable-tclinterp"
-  ++ lib.optional multibyteSupport    "--enable-multibyte"
-  ++ lib.optional cscopeSupport       "--enable-cscope"
-  ++ lib.optional netbeansSupport     "--enable-netbeans"
-  ++ lib.optional ximSupport          "--enable-xim";
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ lib.optional wrapPythonDrv makeWrapper
-  ++ lib.optional nlsSupport gettext
-  ++ lib.optional perlSupport perl
-  ++ lib.optional (guiSupport == "gtk3") wrapGAppsHook
-  ;
-
-  buildInputs = [
-    ncurses
-    glib
-  ]
-    # All X related dependencies
-    ++ lib.optionals (guiSupport == "gtk2" || guiSupport == "gtk3") [
-      libSM
-      libICE
-      libX11
-      libXext
-      libXpm
-      libXt
-      libXaw
-      libXau
-      libXmu
-    ]
-    ++ lib.optional (guiSupport == "gtk2") gtk2-x11
-    ++ lib.optional (guiSupport == "gtk3") gtk3-x11
-    ++ lib.optionals darwinSupport [ CoreServices CoreData Cocoa Foundation libobjc ]
-    ++ lib.optional luaSupport lua
-    ++ lib.optional pythonSupport python3
-    ++ lib.optional tclSupport tcl
-    ++ lib.optional rubySupport ruby;
-
-  # error: '__declspec' attributes are not enabled; use '-fdeclspec' or '-fms-extensions' to enable support for __declspec attributes
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-fdeclspec";
-
-  preConfigure = lib.optionalString ftNixSupport ''
-      cp ${vimPlugins.vim-nix.src}/ftplugin/nix.vim runtime/ftplugin/nix.vim
-      cp ${vimPlugins.vim-nix.src}/indent/nix.vim runtime/indent/nix.vim
-    '';
-
-  preInstall = ''
-    mkdir -p $out/share/applications $out/share/icons/{hicolor,locolor}/{16x16,32x32,48x48}/apps
-  '';
-
-  postInstall = ''
-    ln -s $out/bin/vim $out/bin/vi
-  '' + lib.optionalString stdenv.isLinux ''
-    ln -sfn '${nixosRuntimepath}' "$out"/share/vim/vimrc
-  '';
-
-  postFixup = lib.optionalString wrapPythonDrv ''
-    wrapProgram "$out/bin/vim" --prefix PATH : "${python3}/bin" \
-      --set NIX_PYTHONPATH "${python3}/${python3.sitePackages}"
-  '';
-
-  dontStrip = true;
-}
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
new file mode 100644
index 000000000000..dc361d8e8807
--- /dev/null
+++ b/pkgs/applications/editors/vim/full.nix
@@ -0,0 +1,187 @@
+{ source ? "default", callPackage, lib, stdenv, ncurses, pkg-config, gettext
+, writeText, config, glib, gtk2-x11, gtk3-x11, lua, python3, perl, tcl, ruby
+, libX11, libXext, libSM, libXpm, libXt, libXaw, libXau, libXmu
+, libICE
+, vimPlugins
+, makeWrapper
+, wrapGAppsHook
+, runtimeShell
+
+# apple frameworks
+, CoreServices, CoreData, Cocoa, Foundation, libobjc
+
+, features          ? "huge" # One of tiny, small, normal, big or huge
+, wrapPythonDrv     ? false
+, guiSupport        ? config.vim.gui or (if stdenv.isDarwin then "gtk2" else "gtk3")
+, luaSupport        ? config.vim.lua or true
+, perlSupport       ? config.vim.perl or false      # Perl interpreter
+, pythonSupport     ? config.vim.python or true     # Python interpreter
+, rubySupport       ? config.vim.ruby or true       # Ruby interpreter
+, nlsSupport        ? config.vim.nls or false       # Enable NLS (gettext())
+, tclSupport        ? config.vim.tcl or false       # Include Tcl interpreter
+, multibyteSupport  ? config.vim.multibyte or false # Enable multibyte editing support
+, cscopeSupport     ? config.vim.cscope or true     # Enable cscope interface
+, netbeansSupport   ? config.netbeans or true       # Enable NetBeans integration support.
+, ximSupport        ? config.vim.xim or true        # less than 15KB, needed for deadkeys
+, darwinSupport     ? config.vim.darwin or false    # Enable Darwin support
+, ftNixSupport      ? config.vim.ftNix or true      # Add nix indentation support from vim-nix (not needed for basic syntax highlighting)
+}:
+
+
+let
+  nixosRuntimepath = writeText "nixos-vimrc" ''
+    set nocompatible
+    syntax on
+
+    function! NixosPluginPath()
+      let seen = {}
+      for p in reverse(split($NIX_PROFILES))
+        for d in split(glob(p . '/share/vim-plugins/*'))
+          let pluginname = substitute(d, ".*/", "", "")
+          if !has_key(seen, pluginname)
+            exec 'set runtimepath^='.d
+            let after = d."/after"
+            if isdirectory(after)
+              exec 'set runtimepath^='.after
+            endif
+            let seen[pluginname] = 1
+          endif
+        endfor
+      endfor
+    endfunction
+
+    execute NixosPluginPath()
+
+    if filereadable("/etc/vimrc")
+      source /etc/vimrc
+    elseif filereadable("/etc/vim/vimrc")
+      source /etc/vim/vimrc
+    endif
+  '';
+
+  common = callPackage ./common.nix {};
+
+in stdenv.mkDerivation {
+
+  pname = "vim-full";
+
+  inherit (common) version postPatch hardeningDisable enableParallelBuilding meta;
+
+  src = builtins.getAttr source {
+    default = common.src; # latest release
+  };
+
+  patches = [ ./cflags-prune.diff ];
+
+  configureFlags = [
+    "--with-features=${features}"
+    "--disable-xsmp"              # XSMP session management
+    "--disable-xsmp_interact"     # XSMP interaction
+    "--disable-workshop"          # Sun Visual Workshop support
+    "--disable-sniff"             # Sniff interface
+    "--disable-hangulinput"       # Hangul input support
+    "--disable-fontset"           # X fontset output support
+    "--disable-acl"               # ACL support
+    "--disable-gpm"               # GPM (Linux mouse daemon)
+    "--disable-mzschemeinterp"
+    "--disable-gtk_check"
+    "--disable-gtk2_check"
+    "--disable-gnome_check"
+    "--disable-motif_check"
+    "--disable-athena_check"
+    "--disable-nextaf_check"
+    "--disable-carbon_check"
+    "--disable-gtktest"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "vim_cv_toupper_broken=no"
+    "--with-tlib=ncurses"
+    "vim_cv_terminfo=yes"
+    "vim_cv_tgetent=zero" # it does on native anyway
+    "vim_cv_tty_group=tty"
+    "vim_cv_tty_mode=0660"
+    "vim_cv_getcwd_broken=no"
+    "vim_cv_stat_ignores_slash=yes"
+    "vim_cv_memmove_handles_overlap=yes"
+  ]
+    ++ lib.optional (guiSupport == "gtk2" || guiSupport == "gtk3") "--enable-gui=${guiSupport}"
+  ++ lib.optional stdenv.isDarwin
+     (if darwinSupport then "--enable-darwin" else "--disable-darwin")
+  ++ lib.optionals luaSupport [
+    "--with-lua-prefix=${lua}"
+    "--enable-luainterp"
+  ] ++ lib.optionals lua.pkgs.isLuaJIT [
+    "--with-luajit"
+  ]
+  ++ lib.optionals pythonSupport [
+    "--enable-python3interp=yes"
+    "--with-python3-config-dir=${python3}/lib"
+    # Disables Python 2
+    "--disable-pythoninterp"
+  ]
+  ++ lib.optional nlsSupport          "--enable-nls"
+  ++ lib.optional perlSupport         "--enable-perlinterp"
+  ++ lib.optional rubySupport         "--enable-rubyinterp"
+  ++ lib.optional tclSupport          "--enable-tclinterp"
+  ++ lib.optional multibyteSupport    "--enable-multibyte"
+  ++ lib.optional cscopeSupport       "--enable-cscope"
+  ++ lib.optional netbeansSupport     "--enable-netbeans"
+  ++ lib.optional ximSupport          "--enable-xim";
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optional wrapPythonDrv makeWrapper
+  ++ lib.optional nlsSupport gettext
+  ++ lib.optional perlSupport perl
+  ++ lib.optional (guiSupport == "gtk3") wrapGAppsHook
+  ;
+
+  buildInputs = [
+    ncurses
+    glib
+  ]
+    # All X related dependencies
+    ++ lib.optionals (guiSupport == "gtk2" || guiSupport == "gtk3") [
+      libSM
+      libICE
+      libX11
+      libXext
+      libXpm
+      libXt
+      libXaw
+      libXau
+      libXmu
+    ]
+    ++ lib.optional (guiSupport == "gtk2") gtk2-x11
+    ++ lib.optional (guiSupport == "gtk3") gtk3-x11
+    ++ lib.optionals darwinSupport [ CoreServices CoreData Cocoa Foundation libobjc ]
+    ++ lib.optional luaSupport lua
+    ++ lib.optional pythonSupport python3
+    ++ lib.optional tclSupport tcl
+    ++ lib.optional rubySupport ruby;
+
+  # error: '__declspec' attributes are not enabled; use '-fdeclspec' or '-fms-extensions' to enable support for __declspec attributes
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-fdeclspec";
+
+  preConfigure = lib.optionalString ftNixSupport ''
+      cp ${vimPlugins.vim-nix.src}/ftplugin/nix.vim runtime/ftplugin/nix.vim
+      cp ${vimPlugins.vim-nix.src}/indent/nix.vim runtime/indent/nix.vim
+    '';
+
+  preInstall = ''
+    mkdir -p $out/share/applications $out/share/icons/{hicolor,locolor}/{16x16,32x32,48x48}/apps
+  '';
+
+  postInstall = ''
+    ln -s $out/bin/vim $out/bin/vi
+  '' + lib.optionalString stdenv.isLinux ''
+    ln -sfn '${nixosRuntimepath}' "$out"/share/vim/vimrc
+  '';
+
+  postFixup = lib.optionalString wrapPythonDrv ''
+    wrapProgram "$out/bin/vim" --prefix PATH : "${python3}/bin" \
+      --set NIX_PYTHONPATH "${python3}/${python3.sitePackages}"
+  '';
+
+  dontStrip = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e08cfb6996..15d02959fbea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34846,7 +34846,7 @@ with pkgs;
 
   macvim = callPackage ../applications/editors/vim/macvim-configurable.nix { stdenv = clangStdenv; };
 
-  vim-full = vimUtils.makeCustomizable (callPackage ../applications/editors/vim/configurable.nix {
+  vim-full = vimUtils.makeCustomizable (callPackage ../applications/editors/vim/full.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices Cocoa Foundation CoreData;
     inherit (darwin) libobjc;
   });
