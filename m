From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] torchdata-bin: additional dependencies
Date: Sun, 21 Aug 2022 18:42:37 +0000
Message-ID: <187779.patch.0fa8b55dd1cb@nixpkgs.nixlore.dev>
In-Reply-To: <187779@nixpkgs.nixlore.dev>
References: <187779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187779/commits/0fa8b55dd1cb8b45a246b72e4179eea6ddf78eb8
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchdata/bin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/torchdata/bin.nix b/pkgs/development/python-modules/torchdata/bin.nix
index bee5c82e19ab..7c5da2e19c49 100644
--- a/pkgs/development/python-modules/torchdata/bin.nix
+++ b/pkgs/development/python-modules/torchdata/bin.nix
@@ -5,8 +5,11 @@
 , stdenv
 
 # Propagated build inputs
+, portalocker
 , pytorch
 , requests
+, urllib3
+, zlib
 
 # Python version
 , pythonOlder
@@ -31,6 +34,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     pytorch
     requests
+    portalocker
+    urllib3
   ];
 
   pythonImportsCheck = [ "torchdata" ];
