From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.dparse: add pythonImportsCheck
Date: Tue, 20 Sep 2022 19:51:05 +0000
Message-ID: <192120.patch.75239879b7c0@nixpkgs.nixlore.dev>
In-Reply-To: <192120@nixpkgs.nixlore.dev>
References: <192120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192120/commits/75239879b7c0344ed5f8717fdc35424e39e7832c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dparse/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
index 80cf953df200..d91bdb507a65 100644
--- a/pkgs/development/python-modules/dparse/default.nix
+++ b/pkgs/development/python-modules/dparse/default.nix
@@ -30,6 +30,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "dparse"
+  ];
+
   disabledTests = [
     # requires unpackaged dependency pipenv
     "test_update_pipfile"
