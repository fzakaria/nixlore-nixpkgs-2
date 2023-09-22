From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.cymem: add format
Date: Fri, 22 Sep 2023 04:32:55 +0000
Message-ID: <256618.patch.ae9cd9ff9880@nixpkgs.nixlore.dev>
In-Reply-To: <256618@nixpkgs.nixlore.dev>
References: <256618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256618/commits/ae9cd9ff98806535ecd32c4a2ac82f52a5ae9bc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/cymem/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
index 914430600d01..5b7fdda510bf 100644
--- a/pkgs/development/python-modules/cymem/default.nix
+++ b/pkgs/development/python-modules/cymem/default.nix
@@ -3,11 +3,15 @@
 , fetchFromGitHub
 , cython
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "cymem";
   version = "2.0.8";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "explosion";
