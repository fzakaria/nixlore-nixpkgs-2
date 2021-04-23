From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python2Packages.scandir: python 2 only"
Date: Fri, 23 Apr 2021 06:05:51 +0000
Message-ID: <120302.patch.633704bdb4d7@nixpkgs.nixlore.dev>
In-Reply-To: <120302@nixpkgs.nixlore.dev>
References: <120302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120302/commits/633704bdb4d73778ad2545710df81e7c1057c9f3
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 24896293e40cecb2f22cc4db0a13c41697745049.
---
 pkgs/development/python-modules/graphite-web/default.nix | 6 +++---
 pkgs/development/python-modules/pathlib2/default.nix     | 4 ++--
 pkgs/top-level/python-packages.nix                       | 2 ++
 pkgs/top-level/python2-packages.nix                      | 2 --
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index d2d6a78436ac..81260110f929 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -1,6 +1,4 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
+{ lib, buildPythonPackage, fetchPypi
 , django
 , memcached
 , txamqp
@@ -11,6 +9,7 @@
 , cairocffi
 , whisper
 , whitenoise
+, scandir
 , urllib3
 , six
 }:
@@ -39,6 +38,7 @@ buildPythonPackage rec {
     cairocffi
     whisper
     whitenoise
+    scandir
     urllib3
     six
   ];
diff --git a/pkgs/development/python-modules/pathlib2/default.nix b/pkgs/development/python-modules/pathlib2/default.nix
index b21536060d3a..6e04f2e7a030 100644
--- a/pkgs/development/python-modules/pathlib2/default.nix
+++ b/pkgs/development/python-modules/pathlib2/default.nix
@@ -3,9 +3,9 @@
 , fetchPypi
 , six
 , pythonOlder
-, scandir ? null
+, scandir
 , glibcLocales
-, mock ? null
+, mock
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 12f579dc0552..710ecc20a6ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7113,6 +7113,8 @@ in {
 
   scales = callPackage ../development/python-modules/scales { };
 
+  scandir = callPackage ../development/python-modules/scandir { };
+
   scapy = callPackage ../development/python-modules/scapy { };
 
   schedule = callPackage ../development/python-modules/schedule { };
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 474d3c2f9510..86e8165719f7 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -516,8 +516,6 @@ with self; with super; {
 
   sandboxlib = callPackage ../development/python-modules/sandboxlib { };
 
-  scandir = callPackage ../development/python-modules/scandir { };
-
   scikitlearn = callPackage ../development/python-modules/scikitlearn/0.20.nix {
     inherit (pkgs) gfortran glibcLocales;
   };
