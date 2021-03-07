From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/81] pythonPackages.mlxtend: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:35 +0000
Message-ID: <115303.patch.2a31c4ec1b35@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/2a31c4ec1b359b38179d3c3c741ee25a490b293d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlxtend/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
index 44402b36ec08..17928eca929f 100644
--- a/pkgs/development/python-modules/mlxtend/default.nix
+++ b/pkgs/development/python-modules/mlxtend/default.nix
@@ -24,8 +24,12 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ pytestCheckHook ];
+
   # image tests download files over the network
-  pytestFlagsArray = [ "-sv" "--ignore=mlxtend/image" ];
+  pytestFlagsArray = [ "-sv" ];
+
+  disabledTestPaths = [ "mlxtend/image" ];
+
   # Fixed in master, but failing in release version
   # see: https://github.com/rasbt/mlxtend/pull/721
   disabledTests = [ "test_variance_explained_ratio" ];
