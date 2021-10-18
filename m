From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Mon, 18 Oct 2021 15:54:13 +0000
Message-ID: <142098.patch.fc5442545ad9@nixpkgs.nixlore.dev>
In-Reply-To: <142098@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098/commits/fc5442545ad9302771d1bf39f0b4ecd7609c90f2
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/barman/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
index c1f6c2ebc9ee..1df6e03a3305 100644
--- a/pkgs/tools/misc/barman/default.nix
+++ b/pkgs/tools/misc/barman/default.nix
@@ -1,10 +1,7 @@
 { fetchFromGitHub
 , lib
-, python39Packages
+, python3Packages
 }:
-let
-  pythonPackages = python39Packages;
-in
 pythonPackages.buildPythonApplication rec {
   pname = "barman";
   version = "2.15";
@@ -16,12 +13,12 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "127cqndg0405rad9jzba1mfhpqmyfa3kx16w345kd4n822w17ak9";
   };
 
-  checkInputs = with pythonPackages; [
+  checkInputs = with python3Packages; [
     mock
     pytestCheckHook
   ];
 
-  propagatedBuildInputs = with pythonPackages; [
+  propagatedBuildInputs = with python3Packages; [
     argcomplete
     argh
     azure-identity
