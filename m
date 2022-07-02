From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bup: allow disabling web support
Date: Sat, 02 Jul 2022 16:33:14 +0000
Message-ID: <179924.patch.5fd4f61a2e44@nixpkgs.nixlore.dev>
In-Reply-To: <179924@nixpkgs.nixlore.dev>
References: <179924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179924/commits/5fd4f61a2e447e99e411364a9c4744254789a541
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/bup/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
index 072166f7a5b0..39e590576797 100644
--- a/pkgs/tools/backup/bup/default.nix
+++ b/pkgs/tools/backup/bup/default.nix
@@ -1,10 +1,16 @@
 { lib, stdenv, fetchFromGitHub, makeWrapper
 , perl, pandoc, python3Packages, git
 , par2cmdline ? null, par2Support ? true
+# Disabled on aarch64-darwin since tornado depends on pyOpenSSL which doesn't
+# work on this platform. See:
+#    https://github.com/NixOS/nixpkgs/pull/172397
+, webSupport ? !(stdenv.isDarwin && stdenv.isAarch64)
 }:
 
 assert par2Support -> par2cmdline != null;
 
+assert webSupport -> python3Packages.tornado != null;
+
 let version = "0.32"; in
 
 with lib;
@@ -23,8 +29,9 @@ stdenv.mkDerivation {
   buildInputs = [
     git
     (python3Packages.python.withPackages
-      (p: with p; [ setuptools tornado ]
-        ++ lib.optionals (!stdenv.isDarwin) [ pyxattr pylibacl fuse ]))
+      (p: with p; [ setuptools ]
+        ++ lib.optionals (!stdenv.isDarwin) [ pyxattr pylibacl fuse ]
+        ++ lib.optionals (webSupport) [ tornado ]))
   ];
   nativeBuildInputs = [ pandoc perl makeWrapper ];
 
