From: "Ivan Babrou" <github@ivan.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.protobuf: remove no longer useful NIX_CFLAGS_COMPILE
Date: Wed, 10 Feb 2021 07:07:15 +0000
Message-ID: <112622.patch.631aeb11cfca@nixpkgs.nixlore.dev>
In-Reply-To: <112622@nixpkgs.nixlore.dev>
References: <112622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112622/commits/631aeb11cfca961c9fe40067fb85ce6b1d2498f7
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* It builds fine on `x86_64-darwin`
* It allows builds on `aarch64-darwin` (#105026)
* There are no Python versions older than 2.7
---
 pkgs/development/python-modules/protobuf/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
index e7bbdd6ccdf8..aa4d00892dd8 100644
--- a/pkgs/development/python-modules/protobuf/default.nix
+++ b/pkgs/development/python-modules/protobuf/default.nix
@@ -20,12 +20,6 @@ buildPythonPackage {
   inherit disabled;
   doCheck = doCheck && !isPy27; # setuptools>=41.4 no longer collects correctly on python2
 
-  NIX_CFLAGS_COMPILE = toString (
-    # work around python distutils compiling C++ with $CC
-    lib.optional stdenv.isDarwin "-I${libcxx}/include/c++/v1"
-    ++ lib.optional (lib.versionOlder protobuf.version "2.7.0") "-std=c++98"
-  );
-
   outputs = [ "out" "dev" ];
 
   propagatedBuildInputs = [ six ] ++ lib.optionals isPy27 [ google-apputils ];
