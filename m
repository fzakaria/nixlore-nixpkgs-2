From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python310Packages.owslib: disable on unsupported Python releases
Date: Tue, 21 Feb 2023 12:41:51 +0000
Message-ID: <217498.patch.952e9b468f80@nixpkgs.nixlore.dev>
In-Reply-To: <217498@nixpkgs.nixlore.dev>
References: <217498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217498/commits/952e9b468f80f0035471fbe06e2c4eb1ccbe5390
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/owslib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 07617bcaacb9..14f7438a4d06 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -7,6 +7,7 @@
 , pytz
 , pyyaml
 , requests
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -14,6 +15,8 @@ buildPythonPackage rec {
   version = "0.28.0";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-2tA/XZVcFqdjlU1VT2MxjNMDeu96vQj8Vk9eg/cvq5Q=";
