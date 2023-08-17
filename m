From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.starlette: add patch for CVE-2023-29159
Date: Thu, 17 Aug 2023 18:07:33 +0000
Message-ID: <249784.patch.71e2024b99ba@nixpkgs.nixlore.dev>
In-Reply-To: <249784@nixpkgs.nixlore.dev>
References: <249784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249784/commits/71e2024b99ba0de775eebdd9c4bbf6d6be32713e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlette/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index 20a9a0d81f78..3a4b671d9df6 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , hatchling
 
 # runtime
@@ -34,6 +35,14 @@ buildPythonPackage rec {
     hash = "sha256-/zYqYmmCcOLU8Di9b4BzDLFtB5wYEEF1bYN6u2rb8Lg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-29159.patch";
+      url = "https://github.com/encode/starlette/commit/1797de464124b090f10cf570441e8292936d63e3.patch";
+      hash = "sha256-IZFFc0hE4eBFMltpsNPMJ0u6mobrXtd87LXrUIGbBa0=";
+    })
+  ];
+
   nativeBuildInputs = [
     hatchling
   ];
