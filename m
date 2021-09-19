From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] odpdown: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 21:01:47 +0000
Message-ID: <138573.patch.4ff280efd727@nixpkgs.nixlore.dev>
In-Reply-To: <138573@nixpkgs.nixlore.dev>
References: <138573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138573/commits/4ff280efd727d34de76607740655b55f00cb24a0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/odpdown/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/typesetting/odpdown/default.nix b/pkgs/tools/typesetting/odpdown/default.nix
index 7b20d230b9f7..85dcece956fb 100644
--- a/pkgs/tools/typesetting/odpdown/default.nix
+++ b/pkgs/tools/typesetting/odpdown/default.nix
@@ -1,13 +1,15 @@
-{ lib, fetchurl, pythonPackages, libreoffice }:
+{ lib, fetchFromGitHub, pythonPackages, libreoffice }:
 
 pythonPackages.buildPythonApplication rec {
 
   pname = "odpdown";
   version = "0.4.1";
 
-  src = fetchurl {
-    url = "https://github.com/thorstenb/odpdown/archive/v${version}.tar.gz";
-    sha256 = "005eecc73c65b9d4c09532547940718a7b308cd565f62a213dfa040827d4d565";
+  src = fetchFromGitHub {
+    owner = "thorstenb";
+    repo = "odpdown";
+    rev = "v${version}";
+    sha256 = "r2qbgD9PAalbypt+vjp2YcYggUGPQMEG2FDxMtohqG4=";
   };
 
   propagatedBuildInputs = with pythonPackages; [ libreoffice lpod lxml mistune pillow pygments ];
