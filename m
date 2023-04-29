From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etesync-dav: fix build
Date: Sat, 29 Apr 2023 19:51:57 +0000
Message-ID: <228978.patch.32cc037ff608@nixpkgs.nixlore.dev>
In-Reply-To: <228978@nixpkgs.nixlore.dev>
References: <228978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228978/commits/32cc037ff6084f7163cc68914e75fbb60dab4502
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/etesync-dav/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index a301b12506c9..b1fb1fea467c 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, fetchpatch
 , python3
 , radicale3
 }:
@@ -47,6 +48,14 @@ in python.pkgs.buildPythonApplication rec {
     hash = "sha256-pOLug5MnVdKaw5wedABewomID9LU0hZPCf4kZKKU1yA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "add-missing-comma-in-setup.py.patch";
+      url = "https://github.com/etesync/etesync-dav/commit/040cb7b57205e70515019fb356e508a6414da11e.patch";
+      hash = "sha256-87IpIQ87rgpinvbRwUlWd0xeegn0zfVSiDFYNUqPerg=";
+    })
+  ];
+
   propagatedBuildInputs = with python.pkgs; [
     appdirs
     etebase
@@ -57,6 +66,7 @@ in python.pkgs.buildPythonApplication rec {
     setuptools
     (python.pkgs.toPythonModule (radicale3.override { python3 = python; }))
     requests
+    types-setuptools
   ] ++ requests.optional-dependencies.socks;
 
   doCheck = false;
