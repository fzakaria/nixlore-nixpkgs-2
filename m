From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wip
Date: Wed, 31 Aug 2022 00:24:52 +0000
Message-ID: <189042.patch.bd7de0e7c17a@nixpkgs.nixlore.dev>
In-Reply-To: <189042@nixpkgs.nixlore.dev>
References: <189042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189042/commits/bd7de0e7c17a16885fbe25ffb7c266fffb65dfb9
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libarcus/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
index 5eb874575401..c8c8414dacd5 100644
--- a/pkgs/development/python-modules/libarcus/default.nix
+++ b/pkgs/development/python-modules/libarcus/default.nix
@@ -1,6 +1,7 @@
 { lib, buildPythonPackage, python, fetchFromGitHub
 , fetchpatch
-, cmake, sip, protobuf, pythonOlder, symlinkJoin, pkg-config, j2cli }:
+, cmake, sip, protobuf, setuptools,
+pythonOlder, symlinkJoin, pkg-config, j2cli }:
 
 buildPythonPackage rec {
   pname = "libarcus";
@@ -16,7 +17,7 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.4";
 
-  propagatedBuildInputs = [ sip ];
+  propagatedBuildInputs = [ sip setuptools ];
   nativeBuildInputs = [ cmake python pkg-config ];
   buildInputs = [ protobuf python ];
 
