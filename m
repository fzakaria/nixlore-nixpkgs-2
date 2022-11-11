From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.black: raise ulimit during checkPhase
Date: Fri, 11 Nov 2022 19:03:52 +0000
Message-ID: <200742.patch.537e80cc5baf@nixpkgs.nixlore.dev>
In-Reply-To: <200742@nixpkgs.nixlore.dev>
References: <200742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200742/commits/537e80cc5baf685cdf7ae7ea7a4702e00b279735
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should hopefully fix failing builds
---
 pkgs/development/python-modules/black/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 2dd909a338a5..36c4a571e0fc 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -54,6 +54,9 @@ buildPythonPackage rec {
   '' + lib.optionalString stdenv.isDarwin ''
     # Work around https://github.com/psf/black/issues/2105
     export TMPDIR="/tmp"
+
+    # OsError 24: Too many open files
+    ulimit -n 4096
   '';
 
   disabledTests = [
