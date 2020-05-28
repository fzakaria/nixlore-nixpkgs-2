From: "Alexander Biehl" <alexbiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply @jonringers suggestions
Date: Thu, 28 May 2020 10:41:04 +0000
Message-ID: <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
In-Reply-To: <89099@nixpkgs.nixlore.dev>
References: <89099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89099/commits/a5bdbb895d9c34929a1d7745e615023f30f76fad
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/skein/default.nix | 3 +++
 pkgs/top-level/python-packages.nix                | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
index dd98bdddc3a2..630c4370a87d 100644
--- a/pkgs/development/python-modules/skein/default.nix
+++ b/pkgs/development/python-modules/skein/default.nix
@@ -1,11 +1,13 @@
 { buildPythonPackage
 , callPackage
 , fetchPypi
+, isPy27
 , jre
 , lib
 , pythonPackages
 , stdenv
 }:
+
 let
   pname = "skein";
   version = "0.8.0";
@@ -17,6 +19,7 @@ let
 in
 buildPythonPackage rec {
   inherit pname version src;
+  disabled = isPy27;
 
   propagatedBuildInputs = with pythonPackages; [ cryptography grpcio grpcio-tools jupyter pytest pyyaml requests jre ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d99e2363a1d..7021dd612d1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6338,7 +6338,7 @@ in {
 
   python_statsd = callPackage ../development/python-modules/python_statsd { };
 
-  skein = disabledIf isPy27 (callPackage ../development/python-modules/skein { });
+  skein = callPackage ../development/python-modules/skein { };
 
   stompclient = callPackage ../development/python-modules/stompclient { };
 
