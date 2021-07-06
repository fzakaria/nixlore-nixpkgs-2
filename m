From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.faker: 6.6.3 -> 8.9.1
Date: Tue, 06 Jul 2021 14:12:48 +0000
Message-ID: <129439.patch.030e18823db1@nixpkgs.nixlore.dev>
In-Reply-To: <129439@nixpkgs.nixlore.dev>
References: <129439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129439/commits/030e18823db18cbb51ca58ac1c9a7ed7efc9d3a9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't build anymore, probably since python update
(bisected into vicinity of 3898eb189).  Error:
https://hydra.nixos.org/build/146936942

I suspect it's 7.0.1 that brought the fix we need here,
but I can't see any breaking changes at a glance:
https://github.com/joke2k/faker/blob/v8.9.1/CHANGELOG.md
---
 pkgs/development/python-modules/faker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
index 12f30b20a42b..fffbefc9fbd1 100644
--- a/pkgs/development/python-modules/faker/default.nix
+++ b/pkgs/development/python-modules/faker/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "Faker";
-  version = "6.6.3";
+  version = "8.9.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c2852cadc99a4ebdbf06934e4c15e30f2307d414ead21d15605759602645f152";
+    sha256 = "160gi8f8v8xys9q881lhfi3pr1z62kahi3xhc69aa4zgacck4v0m";
   };
 
   propagatedBuildInputs = [
