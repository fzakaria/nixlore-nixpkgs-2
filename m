From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.json-stream-rs-tokenizer: convert to importCargoLock
Date: Tue, 06 Jun 2023 16:56:51 +0000
Message-ID: <236308.patch.4a5ca54ab8f8@nixpkgs.nixlore.dev>
In-Reply-To: <236308@nixpkgs.nixlore.dev>
References: <236308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236308/commits/4a5ca54ab8f85d02e776203c856bc3c03340e3a4
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because of git dependencies
---
 .../python-modules/json-stream-rs-tokenizer/default.nix  | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
index 299a526dfdd7..f05f831fc26f 100644
--- a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
+++ b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
@@ -27,10 +27,11 @@ buildPythonPackage rec {
     cp ${./Cargo.lock} ./Cargo.lock
   '';
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit src postPatch;
-    name = "${pname}-${version}";
-    hash = "sha256-HwWH8/UWKWOdRmyCVQtNqJxXD55f6zxLY0LhR7JU9ro=";
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = ./Cargo.lock;
+    outputHashes = {
+      "pyo3-file-0.5.0" = "sha256-QsxygdANnYyIH9L/kpL+yH2pwvgwnRCCSFPaOQ/z8sA=";
+    };
   };
 
   nativeBuildInputs = [
