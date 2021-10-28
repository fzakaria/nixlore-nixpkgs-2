From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-lldb: Switch to LLDB from LLVM 13
Date: Thu, 28 Oct 2021 00:45:58 +0000
Message-ID: <143256.patch.e2f76d43cc01@nixpkgs.nixlore.dev>
In-Reply-To: <143256@nixpkgs.nixlore.dev>
References: <143256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143256/commits/e2f76d43cc0112ad21a6ce93a98d0aa4b501466e
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 1.6.8 version of the extension, the author switched to LLVM 13. This
was necessary because the previously-released v1.6.7 version using LLVM
12 was broken.

See https://github.com/vadimcn/vscode-lldb/issues/527 for an example.

However, just upgrading the extension to 1.6.8 as nixpkgs has done is
not enough because we patch the LLDB being used to something that works
on NixOS. This _wasn't_ updated and still pointed at LLDB from LLVM 12.

The author is not updating the LLDB sources fork so I initially was
going to point at the official rustc fork though that'd require building
LLDB. Instead I just tried using the LLDB from nixpkgs directly and it
seems to be working. If someone spots some breakage, we should go back
to overriding the LLDB to point at the rustc fork. I'm not sure if they
are diverging at this moment.

I have confirmed locally that with this change, breakpoints work again
in Rust programs with the extension.
---
 .../vscode-extensions/vscode-lldb/default.nix |  6 ++---
 .../vscode-extensions/vscode-lldb/lldb.nix    | 23 -------------------
 2 files changed, 3 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/misc/vscode-extensions/vscode-lldb/lldb.nix

diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
index 3a01058c99c2..6034e7477b62 100644
--- a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
+++ b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, makeWrapper, callPackage
-, nodePackages, cmake, nodejs, unzip, python3
+{ lib, stdenv, fetchFromGitHub, rustPlatform, makeWrapper
+, nodePackages, cmake, nodejs, unzip, python3, lldb_13
 }:
 assert lib.versionAtLeast python3.version "3.5";
 let
@@ -16,7 +16,7 @@ let
     sha256 = "sha256-/2iyWJfNjvk5n7KwWIu2gc24/21KWibU6IAPN/tJ8Q4=";
   };
 
-  lldb = callPackage ./lldb.nix {};
+  lldb = lldb_13;
 
   adapter = rustPlatform.buildRustPackage {
     pname = "${pname}-adapter";
diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/lldb.nix b/pkgs/misc/vscode-extensions/vscode-lldb/lldb.nix
deleted file mode 100644
index e04e9ad0b5b5..000000000000
--- a/pkgs/misc/vscode-extensions/vscode-lldb/lldb.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# Patched lldb for Rust language support.
-{ lldb_12, fetchFromGitHub }:
-let
-  llvmSrc = fetchFromGitHub {
-    owner = "vadimcn";
-    repo = "llvm-project";
-    rev = "f2e9ff34256cd8c6feaf14359f88ad3f538ed687";
-    sha256 = "sha256-5UsCBu3rtt+l2HZiCswoQJPPh8T6y471TBF4AypdF9I=";
-  };
-in lldb_12.overrideAttrs (oldAttrs: {
-  src = "${llvmSrc}/lldb";
-
-  passthru = (oldAttrs.passthru or {}) // {
-    inherit llvmSrc;
-  };
-
-  doInstallCheck = true;
-  postInstallCheck = (oldAttrs.postInstallCheck or "") + ''
-    versionOutput="$($out/bin/lldb --version)"
-    echo "'lldb --version' returns: $versionOutput"
-    echo "$versionOutput" | grep -q 'rust-enabled'
-  '';
-})
