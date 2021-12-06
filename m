From: "Andrey Kartashov" <akartashov@earnestresearch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pre-commit-hooks: disable test on darwin
Date: Mon, 06 Dec 2021 21:41:55 +0000
Message-ID: <149136.patch.4f4439489d68@nixpkgs.nixlore.dev>
In-Reply-To: <149136@nixpkgs.nixlore.dev>
References: <149136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149136/commits/4f4439489d689bd6e2e985f5d9a4f0bdf6a12efd
X-GitHub-Login: andreyk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They fail and won't be fixed upstream, see
https://github.com/pre-commit/pre-commit-hooks/pull/655
---
 pkgs/development/python-modules/pre-commit-hooks/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pre-commit-hooks/default.nix b/pkgs/development/python-modules/pre-commit-hooks/default.nix
index 530cf826917b..1e573a70382c 100644
--- a/pkgs/development/python-modules/pre-commit-hooks/default.nix
+++ b/pkgs/development/python-modules/pre-commit-hooks/default.nix
@@ -5,6 +5,7 @@
 , pythonOlder
 , pytestCheckHook
 , ruamel-yaml
+, stdenv
 , toml
 }:
 
@@ -30,6 +31,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # Note: this is not likely to ever work on Darwin
+  # https://github.com/pre-commit/pre-commit-hooks/pull/655
+  doCheck = !stdenv.isDarwin;
+
   # the tests require a functional git installation which requires a valid HOME
   # directory.
   preCheck = ''
