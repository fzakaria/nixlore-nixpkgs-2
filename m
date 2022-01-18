From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-freezegun: add pythonImportsCheck
Date: Tue, 18 Jan 2022 22:15:26 +0000
Message-ID: <155528.patch.77c1f235d343@nixpkgs.nixlore.dev>
In-Reply-To: <155528@nixpkgs.nixlore.dev>
References: <155528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155528/commits/77c1f235d343741eab0bc6cea0961127c12afdeb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/types-freezegun/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-freezegun/default.nix b/pkgs/development/python-modules/types-freezegun/default.nix
index 89672d26e8b2..687ddd1b17cc 100644
--- a/pkgs/development/python-modules/types-freezegun/default.nix
+++ b/pkgs/development/python-modules/types-freezegun/default.nix
@@ -6,15 +6,20 @@
 buildPythonPackage rec {
   pname = "types-freezegun";
   version = "1.1.6";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0kxiv0yjbbvp1zx694ir149b26kjzvb6600fh397v32b8jvs8w2w";
+    hash = "sha256-XHCkt0RLjH3SgA4AY9b+chqxEgk5kmT6D3evJT3YsU8=";
   };
 
   # Module doesn't have tests
   doCheck = false;
 
+  pythonImportsCheck = [
+    "freezegun-stubs"
+  ];
+
   meta = with lib; {
     description = "Typing stubs for freezegun";
     homepage = "https://github.com/python/typeshed";
