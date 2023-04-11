From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tockloader: 1.6.0 -> 1.9.0
Date: Tue, 11 Apr 2023 06:44:16 +0000
Message-ID: <225695.patch.51d99c194f91@nixpkgs.nixlore.dev>
In-Reply-To: <225695@nixpkgs.nixlore.dev>
References: <225695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225695/commits/51d99c194f916a7b07aff73bba1bc9a8a39a3a3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tock/tockloader/releases/tag/v1.9.0
---
 .../tools/misc/tockloader/default.nix          | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/tockloader/default.nix b/pkgs/development/tools/misc/tockloader/default.nix
index b3d042cf64d1..931edf0cf23c 100644
--- a/pkgs/development/tools/misc/tockloader/default.nix
+++ b/pkgs/development/tools/misc/tockloader/default.nix
@@ -1,26 +1,28 @@
 { lib
-, python3Packages
+, python3
 }:
 
-python3Packages.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "tockloader";
-  version = "1.6.0";
+  version = "1.9.0";
 
-  src = python3Packages.fetchPypi {
+  src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "1aqkj1nplcw3gmklrhq6vxy6v9ad5mqiw4y1svasak2zkqdk1wyc";
+    hash = "sha256-7W55jugVtamFUL8N3dD1LFLJP2UDQb74V6o96rd/tEg=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = with python3.pkgs; [
     argcomplete
     colorama
     crcmod
+    pycryptodome
     pyserial
-    pytoml
+    questionary
+    toml
     tqdm
   ];
 
-  # has no test suite
+  # Project has no test suite
   checkPhase = ''
     runHook preCheck
     $out/bin/tockloader --version | grep -q ${version}
