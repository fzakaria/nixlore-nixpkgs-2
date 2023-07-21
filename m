From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] python310Packages.sphinxcontrib-apidoc: remove *-nspkg.pth file
Date: Fri, 21 Jul 2023 07:34:20 +0000
Message-ID: <244625.patch.f38f812d77b7@nixpkgs.nixlore.dev>
In-Reply-To: <244625@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625/commits/f38f812d77b72e11a71aa615ff0640d2d318b50e
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-apidoc/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
index 530803478614..16dfbef4c5f6 100644
--- a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptoolsLegacyNamespaceHook
 , pbr
 }:
 
@@ -18,6 +19,10 @@ buildPythonPackage rec {
     rm test-requirements.txt requirements.txt
   '';
 
+  nativeBuildInputs = [
+    setuptoolsLegacyNamespaceHook
+  ];
+
   propagatedBuildInputs = [
     pbr
   ];
