From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pygit2: fix compiling with libgit2 1.5.0
Date: Wed, 13 Jul 2022 12:17:28 +0000
Message-ID: <181358.patch.b05ea192326e@nixpkgs.nixlore.dev>
In-Reply-To: <181358@nixpkgs.nixlore.dev>
References: <181358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181358/commits/b05ea192326e42cd57c80baf96bcd1f6b1853f1b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygit2/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pygit2/default.nix b/pkgs/development/python-modules/pygit2/default.nix
index 71589deae6f6..9e293e65a09b 100644
--- a/pkgs/development/python-modules/pygit2/default.nix
+++ b/pkgs/development/python-modules/pygit2/default.nix
@@ -4,6 +4,7 @@
 , cacert
 , cached-property
 , cffi
+, fetchpatch
 , fetchPypi
 , isPyPy
 , libgit2
@@ -24,6 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-IIlEM98RRkgarK434rDzu7/eoCbbL1UGEXC9mCPkCxk=";
   };
 
+  patches = [
+    # libgit 2 fix
+    (fetchpatch {
+      url = "https://github.com/libgit2/pygit2/commit/14b1df84060ea4ab085202382e80672ec1a104e3.patch";
+      includes = [ "src/types.h" ];
+      sha256 = "sha256-2krkyAT30l/olSEl2ugWCsylvGuT7VvkuSFVshIXktA=";
+    })
+  ];
+
   preConfigure = lib.optionalString stdenv.isDarwin ''
     export DYLD_LIBRARY_PATH="${libgit2}/lib"
   '';
