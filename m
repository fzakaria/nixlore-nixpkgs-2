From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.html-sanitizer: add format
Date: Fri, 30 Jun 2023 07:37:18 +0000
Message-ID: <240675.patch.b83192144f73@nixpkgs.nixlore.dev>
In-Reply-To: <240675@nixpkgs.nixlore.dev>
References: <240675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240675/commits/b83192144f73b0fe664157bda143e4a93944d043
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable onb unsupported Python releases
---
 pkgs/development/python-modules/html-sanitizer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index fe84a012e734..8c747d8a7588 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -4,11 +4,15 @@
 , lxml
 , beautifulsoup4
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "html-sanitizer";
   version = "1.9.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "matthiask";
