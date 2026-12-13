From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ecl: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:11:04 +0000
Message-ID: <601991.patch.ec3395868151@nixpkgs.nixlore.dev>
In-Reply-To: <601991@nixpkgs.nixlore.dev>
References: <601991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601991/commits/ec33958681515b3cc53cfd02d7baebfd1e0ed534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ecl/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index c1b63fceeab6..5b7b4f57c1b3 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-oBpbzajFtz5Z3aNJT9E+X+xdtqodrXgsPMO7V/FjNDU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     libtool
     autoconf
@@ -86,6 +89,11 @@ stdenv.mkDerivation rec {
     }"
   '';
 
+  # ecl-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/ecl-config
+  '';
+
   # ECL is used as a bootstrap compiler for SBCL.
   passthru.tests.sbcl = sbcl;
 
