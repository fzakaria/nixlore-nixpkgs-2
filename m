From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: add withConfig function in passthru
Date: Sun, 26 Mar 2023 01:00:29 +0000
Message-ID: <223172.patch.3db28814d6cc@nixpkgs.nixlore.dev>
In-Reply-To: <223172@nixpkgs.nixlore.dev>
References: <223172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223172/commits/3db28814d6ccf70acf3317b61c2926f73c8543c5
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO update doc
---
 pkgs/applications/editors/neovim/default.nix       | 14 +++++++++++---
 pkgs/applications/editors/neovim/tests/default.nix | 12 +++++++++++-
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 83d6796e6847..b01f9612eb04 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -6,6 +6,7 @@
 , tree-sitter
 , CoreServices
 , glibcLocales ? null, procps ? null
+, callPackage
 
 # now defaults to false because some tests can be flaky (clipboard etc), see
 # also: https://github.com/neovim/neovim/issues/16233
@@ -32,8 +33,7 @@ let
       else lua;
 
   pyEnv = python3.withPackages(ps: with ps; [ pynvim msgpack ]);
-in
-  stdenv.mkDerivation rec {
+  nvim = stdenv.mkDerivation rec {
     pname = "neovim-unwrapped";
     version = "0.8.3";
 
@@ -153,4 +153,12 @@ in
       maintainers = with maintainers; [ manveru rvolosatovs ];
       platforms   = platforms.unix;
     };
-  }
+  };
+in
+  nvim.overrideAttrs(oa: {
+
+    passthru = {
+      # returns a wrapped neovim with everything needed
+      withConfig = callPackage ./wrapper.nix { } nvim;
+    };
+  })
diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 707a310b632a..676dd0257134 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -1,6 +1,6 @@
 # run tests by building `neovim.tests`
 { vimUtils, writeText, neovim, vimPlugins
-, lib, fetchFromGitHub, neovimUtils, wrapNeovimUnstable
+, lib, neovimUtils, wrapNeovimUnstable
 , neovim-unwrapped
 , fetchFromGitLab
 , runCommandLocal
@@ -274,4 +274,14 @@ rec {
     export HOME=$TMPDIR
     ${nvim_with_opt_plugin}/bin/nvim -i NONE +quit! -e
   '';
+
+
+  # testing configuration via passthru
+  nvim-passthru = let
+    myNvim = neovim-unwrapped.withConfig nvimConfNix;
+  in
+    runTest nvim_with_opt_plugin ''
+      export HOME=$TMPDIR
+      ${myNvim}/bin/nvim -i NONE +quit! -e
+    '';
 })
