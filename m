From: "Jonathan Ringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "openai: add python3Packages.wandb dependency"
Date: Mon, 21 Mar 2022 19:00:10 +0000
Message-ID: <165150.patch.5817a56433b2@nixpkgs.nixlore.dev>
In-Reply-To: <165150@nixpkgs.nixlore.dev>
References: <165150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165150/commits/5817a56433b25df7a7477fe7bdb71c80759c0afb
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9d237afebb9363882a30505ed81bbbb8a7090cf6.
---
 pkgs/development/python-modules/openai/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index a8b65ea58944..4fb744826b79 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -9,7 +9,6 @@
 , pandas-stubs
 , requests
 , tqdm
-, wandb
 
 # Check dependencies
 , pytest-mock
@@ -36,7 +35,6 @@ buildPythonPackage rec {
     pandas-stubs
     requests
     tqdm
-    wandb
   ];
 
   pythonImportsCheck = [ "openai" ];
