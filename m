From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python310Packages.aioskybell: Substitute illegal version specifier
Date: Sun, 12 Mar 2023 11:52:08 +0000
Message-ID: <220813.patch.efdbd9fb63bc@nixpkgs.nixlore.dev>
In-Reply-To: <220813@nixpkgs.nixlore.dev>
References: <220813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220813/commits/efdbd9fb63bcc0403f8479661b64e8c136c6427f
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Casualty of setuptools improved validation.
---
 pkgs/development/python-modules/aioskybell/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aioskybell/default.nix b/pkgs/development/python-modules/aioskybell/default.nix
index 30f5740fbe6a..4fd3afe9de2c 100644
--- a/pkgs/development/python-modules/aioskybell/default.nix
+++ b/pkgs/development/python-modules/aioskybell/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-aBT1fDFtq1vasTvCnAXKV2vmZ6LBLZqRCiepv1HDJ+Q=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'version="master",' 'version="${version}",'
+  '';
+
   propagatedBuildInputs = [
     aiohttp
     aiofiles
