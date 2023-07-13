From: "Daniel Quernheim" <quernd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.eio_main: depend on `eio_linux` instead of `uring` Otherwise, Eio falls back to using the POSIX backend or fails with "The io_uring backend was disabled at compile-time"
Date: Thu, 13 Jul 2023 12:54:37 +0000
Message-ID: <243268.patch.9b2f3ae0a63f@nixpkgs.nixlore.dev>
In-Reply-To: <243268@nixpkgs.nixlore.dev>
References: <243268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243268/commits/9b2f3ae0a63f8a79530926fe1b850b361ae77dd1
X-GitHub-Login: quernd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eio/main.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eio/main.nix b/pkgs/development/ocaml-modules/eio/main.nix
index 32a6affef0e0..def30f2a0597 100644
--- a/pkgs/development/ocaml-modules/eio/main.nix
+++ b/pkgs/development/ocaml-modules/eio/main.nix
@@ -3,7 +3,7 @@
 , buildDunePackage
 , eio
 , eio_posix
-, uring
+, eio_linux
 }:
 
 buildDunePackage {
@@ -18,6 +18,6 @@ buildDunePackage {
   propagatedBuildInputs = [
     eio_posix
   ] ++ lib.optionals stdenv.isLinux [
-    uring
+    eio_linux
   ];
 }
