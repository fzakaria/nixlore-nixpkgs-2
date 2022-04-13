From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.simple-salesforce: add zeep to propagatedBuildInputs
Date: Wed, 13 Apr 2022 09:12:42 +0000
Message-ID: <168460.patch.7115a9404c7d@nixpkgs.nixlore.dev>
In-Reply-To: <168460@nixpkgs.nixlore.dev>
References: <168460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168460/commits/7115a9404c7d45d037fad3a735a3e7368f6826b5
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building simple-salesforce failes with

    Executing pipInstallPhase
    /build/source/dist /build/source
    Processing ./simple_salesforce-1.11.6-py2.py3-none-any.whl
    ERROR: Could not find a version that satisfies the requirement zeep (from simple-salesforce) (from versions: none)
    ERROR: No matching distribution found for zeep

This fixes the build.
---
 pkgs/development/python-modules/simple-salesforce/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/simple-salesforce/default.nix b/pkgs/development/python-modules/simple-salesforce/default.nix
index a9319779060e..01906b9a7411 100644
--- a/pkgs/development/python-modules/simple-salesforce/default.nix
+++ b/pkgs/development/python-modules/simple-salesforce/default.nix
@@ -6,6 +6,7 @@
 , nose
 , pytz
 , responses
+, zeep
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     authlib
     requests
+    zeep
   ];
 
   checkInputs = [
