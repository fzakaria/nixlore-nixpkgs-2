From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.meeko: 0.4.0 -> 0.5.0
Date: Tue, 01 Aug 2023 05:34:51 +0000
Message-ID: <246497.patch.409982ace435@nixpkgs.nixlore.dev>
In-Reply-To: <246497@nixpkgs.nixlore.dev>
References: <246497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246497/commits/409982ace43554a3d221bfa3e56bbe51bc3abe4c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/forlilab/Meeko/compare/refs/tags/v0.4.0...v0.5.0

Changelog: https://github.com/forlilab/Meeko/releases/tag/refs/tags/v0.5.0
---
 .../python-modules/meeko/default.nix          | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/meeko/default.nix b/pkgs/development/python-modules/meeko/default.nix
index 8e452324b7fe..14162af458fc 100644
--- a/pkgs/development/python-modules/meeko/default.nix
+++ b/pkgs/development/python-modules/meeko/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , numpy
 , pytestCheckHook
 , pythonOlder
@@ -10,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "meeko";
-  version = "0.4.0";
+  version = "0.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.5";
@@ -19,13 +20,22 @@ buildPythonPackage rec {
     owner = "forlilab";
     repo = "Meeko";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BCkKRwz3jK5rNAMtKcGxuvfdIFxRRJpABcedyd1zSKE=";
+    hash = "sha256-pngFu6M63W26P7wd6FUNLuf0NikxtRtVR/pnR5PR6Wo=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "python_requires='>=3.5.*'" "python_requires='>=3.5'"
-  '';
+  patches = [
+    # https://github.com/forlilab/Meeko/issues/60
+    (fetchpatch {
+      name = "fix-unknown-sidechains.patch";
+      url = "https://github.com/forlilab/Meeko/commit/28c9fbfe3b778aa1bd5e8d7e4f3e6edf44633a0c.patch";
+      hash = "sha256-EJbLnbKTTOsTxKtLiU7Af07yjfY63ungGUHbGvrm0AU=";
+    })
+    (fetchpatch {
+      name = "add-test-data.patch";
+      url = "https://github.com/forlilab/Meeko/commit/57b52e3afffb82685cdd1ef1bf6820d55924b97a.patch";
+      hash = "sha256-nLnyIjT68iaY3lAEbH9EJ5jZflhxABBwDqw8kaRKf3k=";
+    })
+  ];
 
   propagatedBuildInputs = [
     # setup.py only requires numpy but others are needed at runtime
