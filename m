From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.localstack*: add localstack as test
Date: Mon, 24 Oct 2022 14:28:53 +0000
Message-ID: <197572.patch.94a95c4f8434@nixpkgs.nixlore.dev>
In-Reply-To: <197572@nixpkgs.nixlore.dev>
References: <197572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197572/commits/94a95c4f8434afaf639d860193bb8d1f0f573d6d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/localstack-client/default.nix           | 7 +++++++
 pkgs/development/python-modules/localstack-ext/default.nix | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/localstack-client/default.nix b/pkgs/development/python-modules/localstack-client/default.nix
index 020b8eed6334..97cbd9968a10 100644
--- a/pkgs/development/python-modules/localstack-client/default.nix
+++ b/pkgs/development/python-modules/localstack-client/default.nix
@@ -3,6 +3,9 @@
 , fetchFromGitHub
 , boto3
 , pytestCheckHook
+
+# downstream dependencies
+, localstack
 }:
 
 buildPythonPackage rec {
@@ -39,6 +42,10 @@ buildPythonPackage rec {
   # For tests
   __darwinAllowLocalNetworking = true;
 
+  passthru.tests = {
+    inherit localstack;
+  };
+
   meta = with lib; {
     description = "A lightweight Python client for LocalStack";
     homepage = "https://github.com/localstack/localstack-python-client";
diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
index 02cc6cbf218d..a3d323edf983 100644
--- a/pkgs/development/python-modules/localstack-ext/default.nix
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -9,6 +9,9 @@
 , python-jose
 , requests
 , tabulate
+
+# Sensitive downstream dependencies
+, localstack
 }:
 
 buildPythonPackage rec {
@@ -50,6 +53,10 @@ buildPythonPackage rec {
   # No tests in repo
   doCheck = false;
 
+  passthru.tests = {
+    inherit localstack;
+  };
+
   meta = with lib; {
     description = "Extensions for LocalStack";
     homepage = "https://github.com/localstack/localstack";
