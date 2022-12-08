From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.dependency-injector: 4.35.3 -> 4.40.0
Date: Thu, 08 Dec 2022 12:26:00 +0000
Message-ID: <205128.patch.950bb6ec53ee@nixpkgs.nixlore.dev>
In-Reply-To: <205128@nixpkgs.nixlore.dev>
References: <205128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205128/commits/950bb6ec53ee1d70507879e51c25efe94a8c453d
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ets-labs/python-dependency-injector/releases/tag/4.40.0
---
 .../python-modules/dependency-injector/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/dependency-injector/default.nix b/pkgs/development/python-modules/dependency-injector/default.nix
index 628e18931255..936e8d97b3c6 100644
--- a/pkgs/development/python-modules/dependency-injector/default.nix
+++ b/pkgs/development/python-modules/dependency-injector/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "dependency-injector";
-  version = "4.35.3";
+  version = "4.40.0";
 
   src = fetchFromGitHub {
     owner = "ets-labs";
     repo = "python-dependency-injector";
     rev = version;
-    sha256 = "sha256-2qe4A2T3EagNCh1zSbPWblVN7p9NH8rNwQQVyESJTdk=";
+    sha256 = "sha256-lcgPFdAgLmv7ILL2VVfqtGSw96aUfPv9oiOhksRtF3k=";
   };
 
   propagatedBuildInputs = [
@@ -42,16 +42,6 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "six>=1.7.0,<=1.15.0" "six"
-  '';
-
-  disabledTestPaths = [
-    # There is no unique identifier to disable the one failing test
-    "tests/unit/ext/test_aiohttp_py35.py"
-  ];
-
   pythonImportsCheck = [ "dependency_injector" ];
 
   meta = with lib; {
