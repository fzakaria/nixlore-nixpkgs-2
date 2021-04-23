From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] neovim: accepts an extraName to distinguish between wrappers
Date: Fri, 23 Apr 2021 19:15:06 +0000
Message-ID: <120445.patch.a793aacf9df5@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445/commits/a793aacf9df56493cd444af27f307d5c96c2a81a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

especially useful to distinguish between the different neovim generated during the tests
---
 pkgs/applications/editors/neovim/wrapper.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index db30832d2398..1feb21387ea7 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -11,8 +11,9 @@ neovim:
 
 let
   wrapper = {
+      extraName ? ""
       # should contain all args but the binary
-      wrapperArgs ? ""
+    , wrapperArgs ? ""
     , manifestRc ? null
     , withPython2 ? false
     , withPython3 ? true,  python3Env ? null
@@ -37,7 +38,7 @@ let
   assert withPython2 -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
 
   symlinkJoin {
-      name = "neovim-${lib.getVersion neovim}";
+      name = "neovim-${lib.getVersion neovim}${extraName}";
       # Remove the symlinks created by symlinkJoin which we need to perform
       # extra actions upon
       postBuild = lib.optionalString stdenv.isLinux ''
