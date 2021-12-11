From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3.pkgs.datadog: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:15 +0000
Message-ID: <150251.patch.d2c9c641662a@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/d2c9c641662a6c01846f60338599efa6206fceea
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/datadog/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index a24f726e346d..413d3553ea5c 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pythonOlder
 , decorator
 , requests
@@ -19,9 +19,11 @@ buildPythonPackage rec {
   pname = "datadog";
   version = "0.42.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-em+sF6fQnxiDq5pFzk/3oWqhpes8xMbN2sf4xT59Hps=";
+  src = fetchFromGitHub {
+     owner = "DataDog";
+     repo = "datadogpy";
+     rev = "v0.42.0";
+     sha256 = "0xvpsp9jc6hij8j9llnk5irrli494k2k8382g6yljdi241v2izzq";
   };
 
   postPatch = ''
