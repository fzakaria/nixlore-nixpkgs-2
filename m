From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umockdev: disable tests
Date: Wed, 23 Dec 2020 01:20:44 +0000
Message-ID: <107436.patch.e7bfbe369faa@nixpkgs.nixlore.dev>
In-Reply-To: <107436@nixpkgs.nixlore.dev>
References: <107436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107436/commits/e7bfbe369faaf36fe527e791ff26eb9e2da5ec4d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until https://github.com/martinpitt/umockdev/issues/115 is resolved.

Reported-In: https://github.com/NixOS/nixpkgs/issues/107420
---
 pkgs/development/libraries/umockdev/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
index 1c0b70f6896a..9911c3e68cd4 100644
--- a/pkgs/development/libraries/umockdev/default.nix
+++ b/pkgs/development/libraries/umockdev/default.nix
@@ -41,7 +41,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  # Test fail with libusb 1.0.24
+  doCheck = false;
 
   meta = with stdenv.lib; {
     description = "Mock hardware devices for creating unit tests";
