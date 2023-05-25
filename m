From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lightgbm: add runHook
Date: Thu, 25 May 2023 12:01:29 +0000
Message-ID: <233982.patch.8d3f727a7167@nixpkgs.nixlore.dev>
In-Reply-To: <233982@nixpkgs.nixlore.dev>
References: <233982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233982/commits/8d3f727a716720e0a805344719690fc3d06594e6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 936351d941ec5f4becc63e9cd16e4344133e9dd0)
---
 pkgs/development/python-modules/lightgbm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index edd8a13b86da..a313aa2233ec 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -48,7 +48,11 @@ buildPythonPackage rec {
   ];
 
   buildPhase = ''
+    runHook preBuild
+
     ${python.pythonForBuild.interpreter} setup.py bdist_wheel ${lib.optionalString gpuSupport "--gpu"}
+
+    runHook postBuild
   '';
 
   postConfigure = ''
