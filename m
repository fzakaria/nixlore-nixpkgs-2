From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/69] python310Packages.turnt: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:21:03 +0000
Message-ID: <251880.patch.429c6bbfa32c@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/429c6bbfa32c9e5facbe3b3578186e59ed6c9820
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/turnt/default.nix          | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turnt/default.nix b/pkgs/development/python-modules/turnt/default.nix
index 1fe1d303856d5..83d4c7e145a05 100644
--- a/pkgs/development/python-modules/turnt/default.nix
+++ b/pkgs/development/python-modules/turnt/default.nix
@@ -1,15 +1,35 @@
-{ lib, buildPythonPackage, fetchPypi, click, tomli }:
+{ lib
+, buildPythonPackage
+, fetchpatch
+, fetchPypi
+, click
+, flit-core
+, tomli
+}:
 
 buildPythonPackage rec {
   pname = "turnt";
   version = "1.11.0";
-  format = "flit";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-XN+qzRgZMSdeBmW0OM36mQ79sRCuP8E++SqH8FOoEq0=";
   };
 
+  patches = [
+    # https://github.com/cucapra/turnt/pull/31
+    (fetchpatch {
+      name = "replace-flit-with-flit-core.patch";
+      url = "https://github.com/cucapra/turnt/commit/7c04ee5997987ce27370a19005eb3473d2a45273.patch";
+      hash = "sha256-oVnYy0IuEWgDNdzxYLcpC53pdY+7fq1kGgRjuLqs/3I=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   propagatedBuildInputs = [
     click
     tomli
