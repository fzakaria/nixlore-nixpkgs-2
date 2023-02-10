From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.pyflunearyou: fix build
Date: Fri, 10 Feb 2023 22:08:58 +0000
Message-ID: <215739.patch.21b688924296@nixpkgs.nixlore.dev>
In-Reply-To: <215739@nixpkgs.nixlore.dev>
References: <215739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215739/commits/21b68892429601e69240952e70f542a9b7ddd142
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflunearyou/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyflunearyou/default.nix b/pkgs/development/python-modules/pyflunearyou/default.nix
index ea59fa0dc10f..cd04d00ee32e 100644
--- a/pkgs/development/python-modules/pyflunearyou/default.nix
+++ b/pkgs/development/python-modules/pyflunearyou/default.nix
@@ -9,6 +9,7 @@
 , pytest-aiohttp
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
 , msgpack
 , ujson
 }:
@@ -27,13 +28,14 @@ buildPythonPackage rec {
     sha256 = "sha256-Q65OSE4qckpvaIvZULBR434i7hwuVM97eSq1Blb1oIU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'ujson = ">=1.35,<5.0"' 'ujson = "*"'
-  '';
+  pythonRelaxDeps = [
+    "aiocache"
+    "ujson"
+  ];
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
