From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/44] python3: don't hardcode -msse2 on darwin
Date: Wed, 09 Feb 2022 00:31:24 +0000
Message-ID: <158734.patch.68d828f64ca8@nixpkgs.nixlore.dev>
In-Reply-To: <158734@nixpkgs.nixlore.dev>
References: <158734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158734/commits/68d828f64ca8cde5dbe85c55ca6563f92482cd4e
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -msse2 flag was hardcoded back when python32 was added in
47d86a83 ('Adding Python 3.2').
---
 pkgs/development/interpreters/python/cpython/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 268f90f96166..5cb6d0a35f0d 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -342,7 +342,6 @@ in with passthru; stdenv.mkDerivation {
       substituteInPlace ./setup.py --replace $i /no-such-path
     done
   '' + optionalString stdenv.isDarwin ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -msse2"
     # Override the auto-detection in setup.py, which assumes a universal build
     export PYTHON_DECIMAL_WITH_MACHINE=${if stdenv.isAarch64 then "uint128" else "x64"}
   '' + optionalString (isPy3k && pythonOlder "3.7") ''
