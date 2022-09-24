From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.bcrypt: add libiconv on darwin
Date: Sat, 24 Sep 2022 02:48:21 +0000
Message-ID: <192687.patch.fd4242a7ebfa@nixpkgs.nixlore.dev>
In-Reply-To: <192687@nixpkgs.nixlore.dev>
References: <192687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192687/commits/fd4242a7ebfa1b7ff016b784f33c25294b9d9c1b
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcrypt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index 051879c2ac1f..a4848c676a94 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -8,6 +8,8 @@
 , pythonOlder
 , cffi
 , pytestCheckHook
+, libiconv
+, stdenv
   # for passthru.tests
 , asyncssh
 , django_4
@@ -45,6 +47,9 @@ buildPythonPackage rec {
     rust.rustc
   ]);
 
+  # Remove when https://github.com/NixOS/nixpkgs/pull/190093 lands.
+  buildInputs = lib.optional stdenv.isDarwin libiconv;
+
   propagatedBuildInputs = [
     cffi
   ];
