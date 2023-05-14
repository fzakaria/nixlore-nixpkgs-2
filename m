From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python311Packages.weaviate-client: disable on unsupported Python releases
Date: Sun, 14 May 2023 07:22:35 +0000
Message-ID: <231802.patch.6fac48341b6f@nixpkgs.nixlore.dev>
In-Reply-To: <231802@nixpkgs.nixlore.dev>
References: <231802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231802/commits/6fac48341b6faf7b770aa824f3f005f49b7a8605
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/weaviate-client/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index 8df8b21543e0..17a6127595dd 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -2,6 +2,7 @@
 , authlib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , tqdm
 , validators
 }:
@@ -9,6 +10,9 @@
 buildPythonPackage rec {
   pname = "weaviate-client";
   version = "3.18.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
