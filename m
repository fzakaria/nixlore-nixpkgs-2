From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] luarocks-nix: bumped luarocks-nix
Date: Mon, 16 Aug 2021 16:59:47 +0000
Message-ID: <134336.patch.1d22aed0417e@nixpkgs.nixlore.dev>
In-Reply-To: <134336@nixpkgs.nixlore.dev>
References: <134336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134336/commits/1d22aed0417ef945552d4dc2abcf04e806162351
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this new version removes support of src.rock but now supports rockspecs embedded in a repo. The goal is to be able to support neovim plugins that provide a rockspec, even when they are not registered on luarocks.
---
 .../tools/misc/luarocks/luarocks-nix.nix          | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
index 4afae97c779b..096a7b8f70ce 100644
--- a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
+++ b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
@@ -2,18 +2,17 @@
 luarocks.overrideAttrs(old: {
   pname = "luarocks-nix";
   version = "2021-01-22";
-  src = /home/teto/luarocks;
-  # src = fetchFromGitHub {
-  #   owner = "nix-community";
-  #   repo = "luarocks-nix";
-  #   rev = "test-speedup";
-  #   sha256 = "sha256-AN4D69IUfCnIWmM7CXWmXeNcTgRCIOamfjYEL4ti9CQ=";
-  # };
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "luarocks-nix";
+    rev = "test-speedup";
+    sha256 = "sha256-WfzLSpIp0V7Ib4sjYvoJHF+/vHaieccvfVAr5W47QsQ=";
+  };
   patches = [];
   # src = builtins.fetchGit {
   #   url = "https://github.com/nix-community/luarocks-nix.git";
   #   ref = "test-speedup";
-  #   rev = "f9cb2285fda1d73bfa8ae33b6102b286dbe1f098";
+  #   rev = "68ebd5356206a625021b9add4ec2f916692a55eb";
   # };
 
   meta.mainProgram = "luarocks";
