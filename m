From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pafy: remove
Date: Thu, 29 Dec 2022 10:37:48 +0000
Message-ID: <208214.patch.703b1c17a5f5@nixpkgs.nixlore.dev>
In-Reply-To: <208214@nixpkgs.nixlore.dev>
References: <208214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208214/commits/703b1c17a5f5777a93e4230d2b41fd66b6a57ad7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All its reverse dependencies were removed
---
 .../python-modules/pafy/default.nix           | 23 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pafy/default.nix

diff --git a/pkgs/development/python-modules/pafy/default.nix b/pkgs/development/python-modules/pafy/default.nix
deleted file mode 100644
index c657a2fa1b12..000000000000
--- a/pkgs/development/python-modules/pafy/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildPythonPackage, youtube-dl, fetchPypi }:
-buildPythonPackage rec {
-  pname = "pafy";
-  version = "0.5.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "364f1d1312c89582d97dc7225cf6858cde27cb11dfd64a9c2bab1a2f32133b1e";
-  };
-
-  # No tests included in archive
-  doCheck = false;
-
-  propagatedBuildInputs = [ youtube-dl ];
-
-  meta = with lib; {
-    description = "A library to download YouTube content and retrieve metadata";
-    homepage = "https://github.com/mps-youtube/pafy";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ odi ];
-  };
-}
-
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 84b81abbd981..930a73733ccd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -129,6 +129,7 @@ mapAliases ({
   nose-cover3 = throw "nose-cover3 has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-02-16
   notifymuch = throw "notifymuch has been promoted to a top-level attribute"; # added 2022-10-02
   ordereddict = throw "ordereddict has been removed because it is only useful on unsupported python versions."; # added 2022-05-28
+  pafy = throw "pafy has been removed because it is unmaintained and only a dependency of mps-youtube, itself superseded by yewtube"; # Added 2023-01-19
   pam = python-pam; # added 2020-09-07.
   PasteDeploy = pastedeploy; # added 2021-10-07
   pathpy = path; # added 2022-04-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4b340a42ba5..5e163e6bcd46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6738,8 +6738,6 @@ self: super: with self; {
 
   packvers = callPackage ../development/python-modules/packvers { };
 
-  pafy = callPackage ../development/python-modules/pafy { };
-
   pagelabels = callPackage ../development/python-modules/pagelabels { };
 
   paho-mqtt = callPackage ../development/python-modules/paho-mqtt { };
