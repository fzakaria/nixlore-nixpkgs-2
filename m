From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.grpcio-tools: 1.48.0 -> 1.47.0
Date: Mon, 08 Aug 2022 22:29:49 +0000
Message-ID: <185733.patch.d29bf3aadaab@nixpkgs.nixlore.dev>
In-Reply-To: <185733@nixpkgs.nixlore.dev>
References: <185733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185733/commits/d29bf3aadaab270129208ca4945388901ceee4be
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-tools/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
index 4797772086ad..75c14553e73b 100644
--- a/pkgs/development/python-modules/grpcio-tools/default.nix
+++ b/pkgs/development/python-modules/grpcio-tools/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, protobuf, grpcio, setuptools }:
+{ lib, buildPythonPackage, fetchPypi, protobuf, grpcio, setuptools, pythonRelaxDepsHook }:
 
 buildPythonPackage rec {
   pname = "grpcio-tools";
@@ -13,6 +13,10 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
+  pythonRelaxDeps = [ "protobuf" ];
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+
   propagatedBuildInputs = [ protobuf grpcio setuptools ];
 
   # no tests in the package
