From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.xarray: add missing packaging dependency
Date: Tue, 28 Jun 2022 07:27:48 +0000
Message-ID: <179423.patch.24fcf87eabdd@nixpkgs.nixlore.dev>
In-Reply-To: <179423@nixpkgs.nixlore.dev>
References: <179423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179423/commits/24fcf87eabddcb54d5b1fedacba506890c91a288
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's present during installation as it's propagated by the tools, but we
still need it at runtime.
---
 pkgs/development/python-modules/xarray/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 85b8ac799c73..5d0ac813e498 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , numpy
+, packaging
 , pandas
 , pytestCheckHook
 , pythonOlder
@@ -30,6 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     numpy
+    packaging
     pandas
   ];
 
