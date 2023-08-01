From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3.pkgs.casa-formats-io: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:33:32 +0000
Message-ID: <246529.patch.0b0e1e4e850e@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/0b0e1e4e850ed1c4a01851a12ecac35793d9e011
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/casa-formats-io/default.nix           | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/casa-formats-io/default.nix b/pkgs/development/python-modules/casa-formats-io/default.nix
index a8ed0ac49495..e35be993a399 100644
--- a/pkgs/development/python-modules/casa-formats-io/default.nix
+++ b/pkgs/development/python-modules/casa-formats-io/default.nix
@@ -5,6 +5,7 @@
 , dask
 , numpy
 , setuptools-scm
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -17,7 +18,13 @@ buildPythonPackage rec {
     hash = "sha256-8iZ+wcSfh5ACTb3/iQAf2qQpwZ6wExWwcdJoLmCEjB0=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  # We use nixpkg's numpy instead of PyPI's oldest-supported-numpy.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "oldest-supported-numpy" "numpy"
+  '';
+
+  nativeBuildInputs = [ setuptools-scm wheel ];
 
   propagatedBuildInputs = [ astropy dask numpy ];
 
