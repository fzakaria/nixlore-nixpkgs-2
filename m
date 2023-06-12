From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matplotlib: add numpy to nativeBuildInputs to fix cross compilation
Date: Mon, 12 Jun 2023 10:42:39 +0000
Message-ID: <237334.patch.bae7e4510ceb@nixpkgs.nixlore.dev>
In-Reply-To: <237334@nixpkgs.nixlore.dev>
References: <237334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237334/commits/bae7e4510ceb199ede4c8a3f05acf127507f8f16
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes cross compilation of matplotlib by adding numpy to
nativeBuildInputs.
---
 pkgs/development/python-modules/matplotlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index d71b9cce7af9..b35d6ec4a0a2 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -116,6 +116,7 @@ buildPythonPackage rec {
     pkg-config
     pybind11
     setuptools-scm
+    numpy
   ];
 
   buildInputs = [
