From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3.pkgs.dask-jobqueue: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:13 +0000
Message-ID: <150251.patch.dfe21999b662@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/dfe21999b662ffcb1849ea9f43c23c7dd477c12a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/dask-jobqueue/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dask-jobqueue/default.nix b/pkgs/development/python-modules/dask-jobqueue/default.nix
index 7a14fbd57796..0bc5e2f85e80 100644
--- a/pkgs/development/python-modules/dask-jobqueue/default.nix
+++ b/pkgs/development/python-modules/dask-jobqueue/default.nix
@@ -3,7 +3,7 @@
 , dask
 , distributed
 , docrep
-, fetchPypi
+, fetchFromGitHub
 , pytest-asyncio
 , pytestCheckHook
 }:
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   version = "0.7.3";
   pname = "dask-jobqueue";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "682d7cc0e6b319b6ab83a7a898680c12e9c77ddc77df380b40041290f55d4e79";
+  src = fetchFromGitHub {
+     owner = "dask";
+     repo = "dask-jobqueue";
+     rev = "0.7.3";
+     sha256 = "060yndyv2i7vrrfca5xg1xkx5g0kdb8asp1ddwvsyy58rznjs63h";
   };
 
   propagatedBuildInputs = [
