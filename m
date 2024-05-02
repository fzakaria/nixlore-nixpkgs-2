From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: tests fail
Date: Thu, 02 May 2024 19:36:45 +0000
Message-ID: <209157.c2091410782@nixpkgs.nixlore.dev>
In-Reply-To: <209157@nixpkgs.nixlore.dev>
References: <209157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209157#issuecomment-2091410782
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this in my fork to be able to run the tests for an upcoming change:
```
commit 5193183c27e59b259b47494435f8da56d9bee8df
Author: Matthieu Coudron <886074+teto@users.noreply.github.com>
Date:   Wed Apr 3 11:42:18 2024 +0200

    neovim-unwrapped: add patch to avoid crash on exit
    
    Quite a recurrent annoying bug:
    https://github.com/neovim/neovim/pull/26537
    
    The problem is that it makes neovim.tests always fail.

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 8aa3fe31085e..6cb15b08b61c 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -3,6 +3,7 @@
 , unibilium, gperf
 , libvterm-neovim
 , tree-sitter
+, fetchpatch
 , fetchurl
 , buildPackages
 , treesitter-parsers ? import ./treesitter-parsers.nix { inherit fetchurl; }
@@ -82,6 +83,11 @@ in {
       # necessary so that nix can handle `UpdateRemotePlugins` for the plugins
       # it installs. See https://github.com/neovim/neovim/issues/9413.
       ./system_rplugin_manifest.patch
+      (fetchpatch {
+        name = "avoid-crash-on-exit.patch";
+        url = "https://github.com/neovim/neovim/commit/b70e88f45d8e48f2fdd408d0dc960ff4777a1bec.patch";
+        sha256 = "sha256-tiHqn+GWyOHj2WYY4+oNCc0KWYzJ89GV8ZNA9pAS5VI=";
+      })
     ];
 
     dontFixCmake = true;
```
Note  that the bug will be fixed with next neovim release, which should happen in the upcoming days/weeks
