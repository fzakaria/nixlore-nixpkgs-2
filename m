From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] python310Packages.sphinxcontrib-log-cabinet: remove *-nspkg.pth file
Date: Fri, 21 Jul 2023 07:34:30 +0000
Message-ID: <244625.patch.98405c8d8f3c@nixpkgs.nixlore.dev>
In-Reply-To: <244625@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625/commits/98405c8d8f3cd2af603f826e29559afaa7ba53a5
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-log-cabinet/default.nix           | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix b/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
index 867d5acc9bae..04cacf74e1f5 100644
--- a/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
@@ -1,4 +1,9 @@
-{ lib, buildPythonPackage, fetchFromGitHub, sphinx }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptoolsLegacyNamespaceHook
+, sphinx
+}:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-log-cabinet";
@@ -9,9 +14,13 @@ buildPythonPackage rec {
     owner = "davidism";
     repo = "sphinxcontrib-log-cabinet";
     rev = "refs/tags/${version}";
-    sha256 = "03cxspgqsap9q74sqkdx6r6b4gs4hq6dpvx4j58hm50yfhs06wn1";
+    hash = "sha256-wXIDNHQelApRkaTv2wyGRD+yTDa9TazJwekqjd/VnQ0=";
   };
 
+  nativeBuildInputs = [
+    setuptoolsLegacyNamespaceHook
+  ];
+
   propagatedBuildInputs = [ sphinx ];
 
   pythonImportsCheck = [ "sphinxcontrib.log_cabinet" ];
