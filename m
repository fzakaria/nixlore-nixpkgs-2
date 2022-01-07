From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.striprtf: add pythonImportsCheck
Date: Fri, 07 Jan 2022 02:24:38 +0000
Message-ID: <153796.patch.789434b790d4@nixpkgs.nixlore.dev>
In-Reply-To: <153796@nixpkgs.nixlore.dev>
References: <153796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153796/commits/789434b790d4cade0eceaff4716fe53b24223072
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/striprtf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/striprtf/default.nix b/pkgs/development/python-modules/striprtf/default.nix
index 8b4adb293831..0e884a09b440 100644
--- a/pkgs/development/python-modules/striprtf/default.nix
+++ b/pkgs/development/python-modules/striprtf/default.nix
@@ -6,12 +6,17 @@
 buildPythonPackage rec {
   pname = "striprtf";
   version = "0.0.19";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "b7f15e11306e466dbe91665409233a06d9fdb4ee156489a3d879579891b04c25";
   };
 
+  pythonImportsCheck = [
+    "striprtf"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/joshy/striprtf";
     description = "A simple library to convert rtf to text";
