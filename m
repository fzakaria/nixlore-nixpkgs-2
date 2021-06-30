From: "laMudri" <lamudri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovim: add wrapRc option
Date: Wed, 30 Jun 2021 22:33:07 +0000
Message-ID: <128827.patch.b9cd966ed60c@nixpkgs.nixlore.dev>
In-Reply-To: <128827@nixpkgs.nixlore.dev>
References: <128827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128827/commits/b9cd966ed60c2ca482bdb4861c836f2e8173f74c
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index bf0d80d1f07d..8a3fd74910b5 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -158,6 +158,7 @@ let
     , viAlias ? false
     , configure ? {}
     , extraName ? ""
+    , wrapRc ? true
   }:
     let
       /* for compatibility with passing extraPythonPackages as a list; added 2018-07-11 */
@@ -172,6 +173,7 @@ let
         inherit withNodeJs withRuby viAlias vimAlias;
         inherit configure;
         inherit extraName;
+        inherit wrapRc;
       };
     in
     assert withPython -> throw "Python2 support has been removed from neovim, please remove withPython and extraPythonPackages.";
