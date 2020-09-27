From: "Niclas Thall" <niclas.thall@zenuity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pure-eval: upgrade to Python 3
Date: Sun, 27 Sep 2020 10:14:27 +0000
Message-ID: <98934.patch.15e1e144dffb@nixpkgs.nixlore.dev>
In-Reply-To: <98934@nixpkgs.nixlore.dev>
References: <98934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98934/commits/15e1e144dffb36ed442b33ab083516a0726e6bb3
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: NixOS#97479
https://hydra.nixos.org/build/127622386
---
 pkgs/development/python-modules/pure-eval/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pure-eval/default.nix b/pkgs/development/python-modules/pure-eval/default.nix
index d7e92f09784b..2807611f4933 100644
--- a/pkgs/development/python-modules/pure-eval/default.nix
+++ b/pkgs/development/python-modules/pure-eval/default.nix
@@ -1,9 +1,11 @@
-{ lib, buildPythonPackage, fetchFromGitHub, setuptools_scm, toml, pytest }:
+{ buildPythonPackage, isPy3k, lib, fetchFromGitHub, setuptools_scm, toml, pytest }:
 
 buildPythonPackage rec {
   pname = "pure_eval";
   version = "0.1.0";
 
+  disabled = !isPy3k;
+
   src = fetchFromGitHub {
     owner = "alexmojaki";
     repo = pname;
