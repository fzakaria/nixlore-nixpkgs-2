From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] anyio, httpx: fix build on aarch64-darwin
Date: Thu, 06 Oct 2022 23:22:30 +0000
Message-ID: <194832.patch.c26c5a4371dc@nixpkgs.nixlore.dev>
In-Reply-To: <194832@nixpkgs.nixlore.dev>
References: <194832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194832/commits/c26c5a4371dc2107fd127131390ae69b5fb051ff
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyio/default.nix | 3 +++
 pkgs/development/python-modules/httpx/default.nix | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index fde9fe67fcca..9d2e2a333590 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -56,6 +56,9 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  # trustme uses pyopenssl
+  doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
+
   checkInputs = [
     curio
     hypothesis
diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
index ab5a6820529e..4085a2e0893f 100644
--- a/pkgs/development/python-modules/httpx/default.nix
+++ b/pkgs/development/python-modules/httpx/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , brotli
 , brotlicffi
 , buildPythonPackage
@@ -63,6 +64,9 @@ buildPythonPackage rec {
     ];
   };
 
+  # trustme uses pyopenssl
+  doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
+
   checkInputs = [
     chardet
     pytestCheckHook
