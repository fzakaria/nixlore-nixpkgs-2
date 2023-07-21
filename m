From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] python310Packages.sphinxcontrib-bayesnet: remove *-nspkg.pth file
Date: Fri, 21 Jul 2023 07:34:21 +0000
Message-ID: <244625.patch.bc420b310149@nixpkgs.nixlore.dev>
In-Reply-To: <244625@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625/commits/bc420b31014934aa2a88a315d0f8198486d72a94
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-bayesnet/default.nix        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix b/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
index 8589689ec8d1..f3ba31a526c6 100644
--- a/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptoolsLegacyNamespaceHook
 , sphinx
 , sphinxcontrib-tikz
 }:
@@ -15,6 +16,10 @@ buildPythonPackage rec {
     hash = "sha256-+M+K8WzQqxQUGgAgGPK+isf3gKK7HOrdI6nNW/V8Wv0=";
   };
 
+  nativeBuildInputs = [
+    setuptoolsLegacyNamespaceHook
+  ];
+
   propagatedBuildInputs = [ sphinx sphinxcontrib-tikz ];
 
   # No tests
