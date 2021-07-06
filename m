From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.ROPGadget: 6.5 -> 6.6
Date: Tue, 06 Jul 2021 08:07:10 +0000
Message-ID: <129411.patch.cb7d50dc6a81@nixpkgs.nixlore.dev>
In-Reply-To: <129411@nixpkgs.nixlore.dev>
References: <129411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129411/commits/cb7d50dc6a81dc470cbb744de8473f8a881ec4fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ROPGadget/default.nix      | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ROPGadget/default.nix b/pkgs/development/python-modules/ROPGadget/default.nix
index 6be0ed48e289..aaf31f06a1cc 100644
--- a/pkgs/development/python-modules/ROPGadget/default.nix
+++ b/pkgs/development/python-modules/ROPGadget/default.nix
@@ -1,16 +1,30 @@
-{ lib, buildPythonPackage, fetchPypi
-, capstone}:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, capstone
+}:
 
 buildPythonPackage rec {
-  pname = "ROPGadget";
+  pname = "ropgadget";
   version = "6.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "dc61186e0114ec67ec7ce374df8fd2ddc2a7cba129a1242338e900a7483fba22";
+  src = fetchFromGitHub {
+    owner = "JonathanSalwan";
+    repo = "ROPgadget";
+    rev = "v${version}";
+    sha256 = "1i0gx0cwhxk6d8byvck17hh83szz3k6ndd118ha3q0r0msap0lz1";
   };
 
-  propagatedBuildInputs = [ capstone ];
+  propagatedBuildInputs = [
+    capstone
+  ];
+
+  # Test suite is working with binaries
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "ropgadget"
+  ];
 
   meta = with lib; {
     description = "Tool to search for gadgets in binaries to facilitate ROP exploitation";
