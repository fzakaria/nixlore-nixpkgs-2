From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] Add python 3.5.2
Date: Thu, 10 Sep 2020 14:14:10 +0000
Message-ID: <97663.patch.0e7017930e29@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/0e7017930e29eef83c80431ac2bdc65478bd3a74
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 13 +++++++++++++
 pkgs/top-level/static.nix                        | 13 +++++++------
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index b05f989714a5..70a5892f430c 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -63,6 +63,19 @@ in {
     inherit passthruFun;
   };
 
+  python352 = callPackage ./cpython {
+    self = python35;
+    sourceVersion = {
+      major = "3";
+      minor = "5";
+      patch = "2";
+      suffix = "";
+    };
+    sha256 = "0h6a5fr7ram2s483lh0pnmc4ncijb8llnpfdxdcl5dxr01hza400";
+    inherit (darwin) configd;
+    inherit passthruFun;
+  };
+
   python35 = callPackage ./cpython {
     self = python35;
     sourceVersion = {
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index fcfe856398ef..27b043278cad 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -264,12 +264,13 @@ in {
     if set ? overrideScope' then set.overrideScope' ocamlStaticAdapter else set
   ) super.ocaml-ng;
 
-  python27 = super.python27.override { static = true; };
-  python35 = super.python35.override { static = true; };
-  python36 = super.python36.override { static = true; };
-  python37 = super.python37.override { static = true; };
-  python38 = super.python38.override { static = true; };
-  python39 = super.python39.override { static = true; };
+  python27  = super.python27.override { static = true; };
+  python352 = super.python352.override { static = true; };
+  python35  = super.python35.override { static = true; };
+  python36  = super.python36.override { static = true; };
+  python37  = super.python37.override { static = true; };
+  python38  = super.python38.override { static = true; };
+  python39  = super.python39.override { static = true; };
   python3Minimal = super.python3Minimal.override { static = true; };
 
 
