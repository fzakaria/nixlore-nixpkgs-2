From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.nbdime: fix build on darwin
Date: Thu, 14 Jul 2022 16:38:40 +0000
Message-ID: <181493.patch.4fddc3c9ea64@nixpkgs.nixlore.dev>
In-Reply-To: <181493@nixpkgs.nixlore.dev>
References: <181493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181493/commits/4fddc3c9ea6431805374e36ccb7b5e9d1eae2094
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix tests that need local network access.
---
 pkgs/development/python-modules/nbdime/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index b3c568d1ebba..da00ff3702dd 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -76,6 +76,8 @@ buildPythonPackage rec {
     "test_merge_input_strategy_inline"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     homepage = "https://github.com/jupyter/nbdime";
     description = "Tools for diffing and merging of Jupyter notebooks.";
