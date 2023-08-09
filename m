From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.minichain: add `doCheck = false;`
Date: Wed, 09 Aug 2023 20:41:09 +0000
Message-ID: <248195.patch.cb1bfe97d3d8@nixpkgs.nixlore.dev>
In-Reply-To: <248195@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195/commits/cb1bfe97d3d8dfe4c1ca60b28dba20870683e923
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minichain/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/minichain/default.nix b/pkgs/development/python-modules/minichain/default.nix
index 259223caa1bf..07c627a86c59 100644
--- a/pkgs/development/python-modules/minichain/default.nix
+++ b/pkgs/development/python-modules/minichain/default.nix
@@ -52,6 +52,9 @@ buildPythonPackage rec {
     openai
   ];
 
+  # As of 0.3.3, the PyPI distribution does not include any tests.
+  doCheck = false;
+
   pythonImportsCheck = [ "minichain" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
