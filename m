From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvex: fix build by relaxing bitstring
Date: Sun, 13 Dec 2026 12:57:28 +0000
Message-ID: <601842.patch.b13630898ef1@nixpkgs.nixlore.dev>
In-Reply-To: <601842@nixpkgs.nixlore.dev>
References: <601842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601842/commits/b13630898ef197ebd8fc7c9836df929ab4a02901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index d40fca51154e..ed9736723d8f 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -33,6 +33,9 @@ buildPythonPackage (finalAttrs: {
     scikit-build-core
   ];
 
+  pythonRelaxDeps = [
+    "bitstring"
+  ];
   dependencies = [
     bitstring
     cffi
