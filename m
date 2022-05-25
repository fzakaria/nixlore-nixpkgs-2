From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.mwoauth: remove stale substituteInPlace
Date: Wed, 25 May 2022 05:31:49 +0000
Message-ID: <174416.patch.285520c567e1@nixpkgs.nixlore.dev>
In-Reply-To: <174416@nixpkgs.nixlore.dev>
References: <174416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174416/commits/285520c567e1b642d7024bb3e323a52eafb8088f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwoauth/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/mwoauth/default.nix b/pkgs/development/python-modules/mwoauth/default.nix
index 3d22e99275a3..1fcd7123ea75 100644
--- a/pkgs/development/python-modules/mwoauth/default.nix
+++ b/pkgs/development/python-modules/mwoauth/default.nix
@@ -29,12 +29,6 @@ buildPythonPackage rec {
     six
   ];
 
-  postPatch = ''
-    # https://github.com/mediawiki-utilities/python-mwoauth/pull/43
-    substituteInPlace setup.py \
-      --replace "PyJWT>=1.0.1,<2.0.0" "PyJWT>=1.0.1"
-  '';
-
   # PyPI source has no tests included
   # https://github.com/mediawiki-utilities/python-mwoauth/issues/44
   doCheck = false;
