From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pyuavcan: add deprecation warning
Date: Wed, 16 Aug 2023 13:08:40 +0000
Message-ID: <249535.patch.7b13a350aa11@nixpkgs.nixlore.dev>
In-Reply-To: <249535@nixpkgs.nixlore.dev>
References: <249535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249535/commits/7b13a350aa11dac70b962db34e3ddd2e110d2e6a
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyuavcan/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyuavcan/default.nix b/pkgs/development/python-modules/pyuavcan/default.nix
index f5152f8e9bf2..718dc578078e 100644
--- a/pkgs/development/python-modules/pyuavcan/default.nix
+++ b/pkgs/development/python-modules/pyuavcan/default.nix
@@ -1,6 +1,10 @@
 { lib, buildPythonPackage, fetchFromGitHub, pythonOlder, numpy, nunavut
 , pyserial , pytest, ruamel-yaml}:
 
+# This has been renamed pycyphal, without any API changes; though this package is
+# quite outdated so transition might not be as seemless as it could be
+# See https://uavcan.org/ (which will redirect to https://opencyphal.org/)
+lib.warn "pyuavcan is deprecated and will be removed in 24.05; use pycyphal instead"
  buildPythonPackage rec {
   pname = "pyuavcan";
   version = "1.1.0.dev1";
