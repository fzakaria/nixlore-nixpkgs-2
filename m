From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] Remove 3.5.9 references
Date: Thu, 10 Sep 2020 14:14:13 +0000
Message-ID: <97663.patch.bff491620ac6@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/bff491620ac636beb28bcee75b09e8973bff754a
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 15 +--------------
 pkgs/top-level/all-packages.nix                  |  5 ++---
 pkgs/top-level/static.nix                        |  2 +-
 3 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 70a5892f430c..2de894eb96e7 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -64,7 +64,7 @@ in {
   };
 
   python352 = callPackage ./cpython {
-    self = python35;
+    self = python352;
     sourceVersion = {
       major = "3";
       minor = "5";
@@ -76,19 +76,6 @@ in {
     inherit passthruFun;
   };
 
-  python35 = callPackage ./cpython {
-    self = python35;
-    sourceVersion = {
-      major = "3";
-      minor = "5";
-      patch = "9";
-      suffix = "";
-    };
-    sha256 = "0jdh9pvx6m6lfz2liwvvhn7vks7qrysqgwn517fkpxb77b33fjn2";
-    inherit (darwin) configd;
-    inherit passthruFun;
-  };
-
   python36 = callPackage ./cpython {
     self = python36;
     sourceVersion = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0f80cbf100f..3c94c55b8b81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9823,7 +9823,7 @@ in
   python2Full = python2.override{x11Support=true;};
   python27Full = python27.override{x11Support=true;};
   python3Full = python3.override{x11Support=true;};
-  python35Full = python35.override{x11Support=true;};
+  python35Full = python352.override{x11Support=true;};
   python36Full = python36.override{x11Support=true;};
   python37Full = python37.override{x11Support=true;};
   python38Full = python38.override{x11Support=true;};
@@ -9835,11 +9835,10 @@ in
   python3Packages = python3.pkgs;
 
   pythonInterpreters = callPackage ./../development/interpreters/python {};
-  inherit (pythonInterpreters) python27 python35 python352 python36 python37 python38 python39 python3Minimal pypy27 pypy36;
+  inherit (pythonInterpreters) python27 python352 python36 python37 python38 python39 python3Minimal pypy27 pypy36;
 
   # Python package sets.
   python27Packages = lib.hiPrioSet (recurseIntoAttrs python27.pkgs);
-  python35Packages = python35.pkgs;
   python352Packages = python352.pkgs;
   python36Packages = python36.pkgs;
   python37Packages = recurseIntoAttrs python37.pkgs;
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 27b043278cad..195485676a57 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -266,7 +266,7 @@ in {
 
   python27  = super.python27.override { static = true; };
   python352 = super.python352.override { static = true; };
-  python35  = super.python35.override { static = true; };
+  #python35  = super.python35.override { static = true; };
   python36  = super.python36.override { static = true; };
   python37  = super.python37.override { static = true; };
   python38  = super.python38.override { static = true; };
