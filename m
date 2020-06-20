From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycryptodome: Fix the cross compilation
Date: Sat, 20 Jun 2020 11:30:00 +0000
Message-ID: <91161.patch.d3125b012f22@nixpkgs.nixlore.dev>
In-Reply-To: <91161@nixpkgs.nixlore.dev>
References: <91161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91161/commits/d3125b012f222e7593411315b619b0cd5dae6868
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycryptodome/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index 63db40dba163..7a3a812b1faa 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -9,6 +9,10 @@ buildPythonPackage rec {
     sha256 = "f1add21b6d179179b3c177c33d18a2186a09cc0d3af41ff5ed3f377360b869f2";
   };
 
+  preBuild = ''
+    export LDSHARED="$CC -shared" # Fix cross compilation, defaults to gcc instead of $CC
+  '';
+
   meta = {
     homepage = "https://www.pycryptodome.org/";
     description = "Python Cryptography Toolkit";
