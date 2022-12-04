From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pythonix: drop
Date: Sun, 04 Dec 2022 00:07:32 +0000
Message-ID: <204371.patch.78b175657a5f@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371/commits/78b175657a5f9a2a3d090d4279ae4f2b549be9b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pythonix is not compatble with nix>2.3 and since we plan to remove nix
2.3 it cannot be supported any longer.
---
 .../python-modules/pythonix/default.nix       | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  5 ---
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pythonix/default.nix

diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
deleted file mode 100644
index 9059e3b424ef..000000000000
--- a/pkgs/development/python-modules/pythonix/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, ninja, boost, meson, pkg-config, nix, isPy3k, python }:
-
-buildPythonPackage rec {
-  pname = "pythonix";
-  version = "0.1.7";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "Mic92";
-    repo = "pythonix";
-    rev = "v${version}";
-    sha256 = "1wxqv3i4bva2qq9mx670bcx0g0irjn68fvk28dwvhay9ndwcspqf";
-  };
-
-  disabled = !isPy3k;
-
-  nativeBuildInputs = [ meson ninja pkg-config ];
-
-  buildInputs = [ nix boost ];
-
-  postInstall = ''
-    # This is typically set by pipInstallHook/eggInstallHook,
-    # so we have to do so manually when using meson
-    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "nix" ];
-
-  meta = with lib; {
-    description = ''
-       Eval nix code from python.
-    '';
-    maintainers = [ ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b7b109c3954f..ea1a3eeb6b57 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -338,6 +338,7 @@ mapAliases ({
   pytest_xdist = pytest-xdist; # added 2021-01-04
   python_simple_hipchat = python-simple-hipchat; # added 2021-07-21
   pytoml = throw "pytoml has been removed because it is unmaintained and is superseded by toml"; # Added 2023-04-11
+  pythonix = throw "pythonix has been removed, because it was archived upstream and it is incompatible with nix>2.3."; # Added 2022-12-04
   pytorch = torch; # added 2022-09-30
   pytorch-bin = torch-bin; # added 2022-09-30
   pytorchWithCuda = torchWithCuda; # added 2022-09-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d03d779c5313..930566b90fb9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11354,11 +11354,6 @@ self: super: with self; {
 
   python-i18n = callPackage ../development/python-modules/python-i18n { };
 
-  pythonix = callPackage ../development/python-modules/pythonix {
-    nix = pkgs.nixVersions.nix_2_3;
-    meson = pkgs.meson.override { python3 = self.python; };
-  };
-
   python-jenkins = callPackage ../development/python-modules/python-jenkins { };
 
   python-jose = callPackage ../development/python-modules/python-jose { };
