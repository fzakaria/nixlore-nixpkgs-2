From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.sanic: fix build on darwin
Date: Mon, 16 May 2022 01:57:39 +0000
Message-ID: <173219.patch.b2b2282f5d41@nixpkgs.nixlore.dev>
In-Reply-To: <173219@nixpkgs.nixlore.dev>
References: <173219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173219/commits/b2b2282f5d41da0db87d5bcf87aa95b9727260e9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OSError: [Errno 24] Too many open files

https://hydra.nixos.org/build/176212923
---
 pkgs/development/python-modules/sanic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 228bf2a56241..ff76e2c56313 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -82,6 +82,9 @@ buildPythonPackage rec {
 
     # needed for relative paths for some packages
     cd tests
+  '' + lib.optionalString stdenv.isDarwin  ''
+    # OSError: [Errno 24] Too many open files
+    ulimit -n 1024
   '';
 
   # uvloop usage is buggy
