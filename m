From: "Sophie Tauchert" <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.pillow: fix build
Date: Tue, 27 Jun 2023 21:17:02 +0000
Message-ID: <240199.patch.8be805dcfb68@nixpkgs.nixlore.dev>
In-Reply-To: <240199@nixpkgs.nixlore.dev>
References: <240199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240199/commits/8be805dcfb681ba5cb8c3a040cdc819708c9f05b
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/generic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 95ecce0522c3..96849337c526 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -43,6 +43,13 @@ buildPythonPackage rec {
     ++ lib.optionals (lib.versionAtLeast version "7.1.0") [ libxcb ]
     ++ lib.optionals (isPyPy) [ tk libX11 ];
 
+  # In preConfigure below, LDFLAGS is set so setuptools tries to append those
+  # flags to LDSHARED and LDCXXSHARED. Both of those default to the values read
+  # from `sysconfig.get_config_vars()` which contains only the former, not the
+  # latter on PyPy. We set LDCXXSHARED to a dummy empty string here to prevent
+  # failure.
+  LDCXXSHARED = lib.optionalString isPyPy "";
+
   # NOTE: we use LCMS_ROOT as WEBP root since there is not other setting for webp.
   # NOTE: The Pillow install script will, by default, add paths like /usr/lib
   # and /usr/include to the search paths. This can break things when building
