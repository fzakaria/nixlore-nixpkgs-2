From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.lz4: fix build
Date: Wed, 17 May 2023 12:19:34 +0000
Message-ID: <232414.patch.9bd662560179@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414/commits/9bd66256017986301bfc41bb5a420014c05e3136
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix problem detected in https://github.com/NixOS/nixpkgs/pull/229472#issuecomment-1544410416.

Since bff6c67911ed74cf560bd2b00fb1da32bd2fed63, now pname is expected to match the name of the package that is built by Python standard tools.
---
 pkgs/development/python-modules/lz4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lz4/default.nix b/pkgs/development/python-modules/lz4/default.nix
index ed06dca7c4c5..2bf7e79c8385 100644
--- a/pkgs/development/python-modules/lz4/default.nix
+++ b/pkgs/development/python-modules/lz4/default.nix
@@ -10,7 +10,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "python-lz4";
+  pname = "lz4";
   version = "4.3.2";
   format = "setuptools";
 
