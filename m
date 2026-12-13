From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvex: fix build by relaxing bitstring
Date: Sun, 13 Dec 2026 12:57:28 +0000
Message-ID: <601842.patch.ae2b84541371@nixpkgs.nixlore.dev>
In-Reply-To: <601842@nixpkgs.nixlore.dev>
References: <601842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601842/commits/ae2b84541371e2a2f52f62ea6e6de951c4f93115
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvex/default.nix | 5 +++--
 pkgs/top-level/python-packages.nix                | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index d40fca51154e..4643018c127d 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  bitstring,
+  bitstring_4,
   buildPackages,
   buildPythonPackage,
   cffi,
@@ -34,7 +34,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    bitstring
+    # pyvex requires bitstring<5 (uses the removed ConstBitStream API)
+    bitstring_4
     cffi
   ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fca2a405b04..02eb2203c948 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2525,8 +2525,8 @@ self: super: with self; {
 
   bitstring = callPackage ../development/python-modules/bitstring { };
 
-  # Only for pyln-proto, which still uses the bitstring 4 API; remove once
-  # pyln-proto supports bitstring 5.
+  # Only for pyln-proto and pyvex, which still use the bitstring 4 API; remove once
+  # they support bitstring 5.
   bitstring_4 = callPackage ../development/python-modules/bitstring/4.nix { };
 
   bitstruct = callPackage ../development/python-modules/bitstruct { };
