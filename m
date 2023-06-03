From: "Alex Auvolat" <alex@adnab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrtlsdr: 0.2.7 -> 0.2.93
Date: Sat, 03 Jun 2023 07:31:03 +0000
Message-ID: <235721.patch.87354cb64027@nixpkgs.nixlore.dev>
In-Reply-To: <235721@nixpkgs.nixlore.dev>
References: <235721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235721/commits/87354cb640274192865ee082f44ae141e4e82bd2
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the need for a patch that was used before, and removes the
dependency on the m2r package which is broken
---
 .../python-modules/pyrtlsdr/default.nix       | 21 ++++---------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pyrtlsdr/default.nix b/pkgs/development/python-modules/pyrtlsdr/default.nix
index ad40aa6f05eb..19ba2a0c1a64 100644
--- a/pkgs/development/python-modules/pyrtlsdr/default.nix
+++ b/pkgs/development/python-modules/pyrtlsdr/default.nix
@@ -3,32 +3,19 @@
 , fetchPypi
 , fetchpatch
 , rtl-sdr
-, m2r
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "pyrtlsdr";
-  version = "0.2.7";
+  version = "0.2.93";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "7942fe2e7821d09206002ea7e820e694094b3f964885123eb6eee1167f39b8da";
+    sha256 = "sha256-LeKbtOQDcIinjokBK8LMhLc9xFxgYIsot9kD9ikjuiY=";
   };
 
-  # Replace pypandoc dependency by m2r
-  # See https://github.com/roger-/pyrtlsdr/pull/78
-  patches = [
-    (fetchpatch {
-      url = "${meta.homepage}/commit/2b7df0b.patch";
-      sha256 = "04h5z80969jgdgrf98b9ps56sybms09xacvmj6rwcfrmanli8rgf";
-    })
-    (fetchpatch {
-      url = "${meta.homepage}/commit/97dc3d0.patch";
-      sha256 = "1v1j0n91jwpsiam2j34yj71z4h39cvk4gi4565zgjrzsq6xr93i0";
-    })
-  ];
-
-  nativeBuildInputs = [ m2r ];
+  propagatedBuildInputs = [ setuptools ];
 
   postPatch = ''
     sed "s|driver_files =.*|driver_files = ['${rtl-sdr}/lib/librtlsdr.so']|" -i rtlsdr/librtlsdr.py
