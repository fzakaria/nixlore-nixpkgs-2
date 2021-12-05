From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python2Packages.flake8: disable since flake8 v4 dropped Python 2 support
Date: Sun, 05 Dec 2021 09:55:50 +0000
Message-ID: <148687.patch.c23daa2a9b68@nixpkgs.nixlore.dev>
In-Reply-To: <148687@nixpkgs.nixlore.dev>
References: <148687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148687/commits/c23daa2a9b68411581d0796211db8fcf9c9f54d6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 138c3b581627430e5ebd448da20a2ca23523246f)
---
 pkgs/development/python-modules/flake8/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index 7f51cd2703c4..c707cb3caaa1 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabled = pythonOlder "3.6";
+
   meta = with lib; {
     description = "Flake8 is a wrapper around pyflakes, pycodestyle and mccabe.";
     homepage = "https://github.com/pycqa/flake8";
