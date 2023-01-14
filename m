From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.aiovlc: 0.1.0 -> 0.3.0
Date: Sat, 14 Jan 2023 14:08:01 +0000
Message-ID: <210706.patch.c7f83f20f95a@nixpkgs.nixlore.dev>
In-Reply-To: <210706@nixpkgs.nixlore.dev>
References: <210706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210706/commits/c7f83f20f95acd63161993bc984953c2a3c30ebd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MartinHjelmare/aiovlc/compare/refs/tags/v0.1.0...v0.3.0

Changelog: https://github.com/MartinHjelmare/aiovlc/blob/v0.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiovlc/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiovlc/default.nix b/pkgs/development/python-modules/aiovlc/default.nix
index 1a6a7388caee..bb15b10aa7af 100644
--- a/pkgs/development/python-modules/aiovlc/default.nix
+++ b/pkgs/development/python-modules/aiovlc/default.nix
@@ -10,18 +10,23 @@
 
 buildPythonPackage rec {
   pname = "aiovlc";
-  version = "0.1.0";
+  version = "0.3.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "jB2V/Wpxmp92wba41mWZAeO63wy3NrkupllGxJMNkFM=";
+    hash = "sha256-ZFLNgPxR5N+hI988POCYJD9QGivs1fYysyFtmxsJQaA=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace \
+      " --cov=aiovlc --cov-report=term-missing:skip-covered" ""
+  '';
+
   propagatedBuildInputs = [
     click
   ];
