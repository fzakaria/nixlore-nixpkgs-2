From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.pytado: add format
Date: Thu, 31 Aug 2023 06:54:39 +0000
Message-ID: <252503.patch.6fe604d65b33@nixpkgs.nixlore.dev>
In-Reply-To: <252503@nixpkgs.nixlore.dev>
References: <252503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252503/commits/6fe604d65b337f1a8baadccb75c4b590f7e2b8fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/pytado/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pytado/default.nix b/pkgs/development/python-modules/pytado/default.nix
index 55e3a392224eb..8575fceadc4f2 100644
--- a/pkgs/development/python-modules/pytado/default.nix
+++ b/pkgs/development/python-modules/pytado/default.nix
@@ -3,11 +3,15 @@
 , fetchFromGitHub
 , pytestCheckHook
 , requests
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pytado";
   version = "0.17.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "wmalgadey";
