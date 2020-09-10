From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] Override not add
Date: Thu, 10 Sep 2020 14:14:14 +0000
Message-ID: <97663.patch.b89154230e8c@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/b89154230e8c0be03c9fe5c2179d1cc3c50e2859
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix                  |  6 +++---
 pkgs/top-level/static.nix                        | 13 ++++++-------
 3 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 2de894eb96e7..68a8968320ba 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -63,8 +63,8 @@ in {
     inherit passthruFun;
   };
 
-  python352 = callPackage ./cpython {
-    self = python352;
+  python35 = callPackage ./cpython {
+    self = python35;
     sourceVersion = {
       major = "3";
       minor = "5";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c94c55b8b81..c9d641034e19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9823,7 +9823,7 @@ in
   python2Full = python2.override{x11Support=true;};
   python27Full = python27.override{x11Support=true;};
   python3Full = python3.override{x11Support=true;};
-  python35Full = python352.override{x11Support=true;};
+  python35Full = python35.override{x11Support=true;};
   python36Full = python36.override{x11Support=true;};
   python37Full = python37.override{x11Support=true;};
   python38Full = python38.override{x11Support=true;};
@@ -9835,11 +9835,11 @@ in
   python3Packages = python3.pkgs;
 
   pythonInterpreters = callPackage ./../development/interpreters/python {};
-  inherit (pythonInterpreters) python27 python352 python36 python37 python38 python39 python3Minimal pypy27 pypy36;
+  inherit (pythonInterpreters) python27 python35 python36 python37 python38 python39 python3Minimal pypy27 pypy36;
 
   # Python package sets.
   python27Packages = lib.hiPrioSet (recurseIntoAttrs python27.pkgs);
-  python352Packages = python352.pkgs;
+  python35Packages = python35.pkgs;
   python36Packages = python36.pkgs;
   python37Packages = recurseIntoAttrs python37.pkgs;
   python38Packages = recurseIntoAttrs python38.pkgs;
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 195485676a57..fcfe856398ef 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -264,13 +264,12 @@ in {
     if set ? overrideScope' then set.overrideScope' ocamlStaticAdapter else set
   ) super.ocaml-ng;
 
-  python27  = super.python27.override { static = true; };
-  python352 = super.python352.override { static = true; };
-  #python35  = super.python35.override { static = true; };
-  python36  = super.python36.override { static = true; };
-  python37  = super.python37.override { static = true; };
-  python38  = super.python38.override { static = true; };
-  python39  = super.python39.override { static = true; };
+  python27 = super.python27.override { static = true; };
+  python35 = super.python35.override { static = true; };
+  python36 = super.python36.override { static = true; };
+  python37 = super.python37.override { static = true; };
+  python38 = super.python38.override { static = true; };
+  python39 = super.python39.override { static = true; };
   python3Minimal = super.python3Minimal.override { static = true; };
 
 
