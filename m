From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cocotb: fix failing build
Date: Wed, 10 May 2023 23:03:32 +0000
Message-ID: <231184.patch.3340907e1415@nixpkgs.nixlore.dev>
In-Reply-To: <231184@nixpkgs.nixlore.dev>
References: <231184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231184/commits/3340907e1415681d4b5de557726118455cf879f1
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jack Leightcap <jack@leightcap.com>
---
 pkgs/development/python-modules/cocotb/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index 137f4146a888..cc2493bb4e63 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -5,6 +5,7 @@
 , setuptools
 , setuptools-scm
 , cocotb-bus
+, find-libpython
 , pytestCheckHook
 , swig
 , verilog
@@ -24,7 +25,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools-scm ];
 
-  buildInputs = [ setuptools ];
+  buildInputs = [ setuptools find-libpython ];
 
   postPatch = ''
     patchShebangs bin/*.py
