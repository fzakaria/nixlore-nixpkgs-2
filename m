From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.py-synologydsm-api: 1.0.2 -> 1.0.4
Date: Thu, 21 Oct 2021 20:38:25 +0000
Message-ID: <142517.patch.32060ee592bd@nixpkgs.nixlore.dev>
In-Reply-To: <142517@nixpkgs.nixlore.dev>
References: <142517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142517/commits/32060ee592bd1a37113fd3a66300ddcf0610ef79
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-synologydsm-api/default.nix    | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/py-synologydsm-api/default.nix b/pkgs/development/python-modules/py-synologydsm-api/default.nix
index ffdd24efe49b..73ac2fcc0191 100644
--- a/pkgs/development/python-modules/py-synologydsm-api/default.nix
+++ b/pkgs/development/python-modules/py-synologydsm-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "py-synologydsm-api";
-  version = "1.0.2";
+  version = "1.0.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
-    owner = "hacf-fr";
+    owner = "mib1185";
     repo = "synologydsm-api";
     rev = "v${version}";
-    sha256 = "sha256-UQdPwvRdv7SCOTxkA1bfskQ9oL/DB0j1TdJE04ODyj8=";
+    sha256 = "1f9fbcp6dbh1c7q1cpppwggnw4m89w14cjdgl64f1bzv72rggpn1";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -24,12 +24,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "synology_dsm" ];
   checkInputs = [ pytestCheckHook ];
 
-  postPatch = ''
-    # was fixed upstream but not released, remove after upgrade to version > 1.0.2
-    substituteInPlace pyproject.toml \
-      --replace "poetry.masonry.api" "poetry.core.masonry.api"
-  '';
-
   meta = with lib; {
     description = "Python API for Synology DSM";
     homepage = "https://github.com/hacf-fr/synologydsm-api";
