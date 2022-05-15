From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.cirq: fix build
Date: Sun, 15 May 2022 01:31:45 +0000
Message-ID: <173079.patch.9a8b76f789c5@nixpkgs.nixlore.dev>
In-Reply-To: <173079@nixpkgs.nixlore.dev>
References: <173079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173079/commits/9a8b76f789c541234bb88561af219190a49587f8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build was failing because it attempted to find top-level packages. See https://github.com/quantumlib/Cirq/issues/5291
---
 pkgs/development/python-modules/cirq/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
index 6e428eeb4ef6..17623817e7b6 100644
--- a/pkgs/development/python-modules/cirq/default.nix
+++ b/pkgs/development/python-modules/cirq/default.nix
@@ -1,4 +1,5 @@
 { buildPythonPackage
+, fetchpatch
 , cirq-aqt
 , cirq-core
 , cirq-google
@@ -14,6 +15,14 @@ buildPythonPackage rec {
   pname = "cirq";
   inherit (cirq-core) version src meta;
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/quantumlib/Cirq/commit/b832db606e5f1850b1eda168a6d4a8e77d8ec711.patch";
+      name = "pr-5330-prevent-implicit-packages.patch";
+      sha256 = "sha256-HTEH3fFxPiBedaz5GxZjXayvoiazwHysKZIOzqwZmbg=";
+    })
+  ];
+
   propagatedBuildInputs = [
     cirq-aqt
     cirq-core
