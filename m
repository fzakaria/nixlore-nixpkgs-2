From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meson-python: Propagate typing-extensions
Date: Sun, 15 Jan 2023 10:32:14 +0000
Message-ID: <210878.patch.8ecc4d8479d0@nixpkgs.nixlore.dev>
In-Reply-To: <210878@nixpkgs.nixlore.dev>
References: <210878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210878/commits/8ecc4d8479d084f1c081d5d4f90c4bca69d935ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is both a build and a runtime dependency for python<3.10.
---
 pkgs/development/python-modules/meson-python/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index d4064e55cb5c..b839c6136804 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     ninja
     pyproject-metadata
     tomli
+  ] ++ lib.optionals (pythonOlder "3.10") [
+    typing-extensions
   ];
 
   # Ugly work-around. Drop ninja dependency.
