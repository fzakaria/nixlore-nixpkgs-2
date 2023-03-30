From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.l18n: remove unused inputs, disable tests
Date: Thu, 30 Mar 2023 22:31:02 +0000
Message-ID: <223974.patch.cf3327c9b16d@nixpkgs.nixlore.dev>
In-Reply-To: <223974@nixpkgs.nixlore.dev>
References: <223974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223974/commits/cf3327c9b16dc03a7a75cdf9b8cc89eaa0342103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up to #218587
---
 pkgs/development/python-modules/l18n/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/l18n/default.nix b/pkgs/development/python-modules/l18n/default.nix
index 61ac6fa3ff1c..cab48d4376f8 100644
--- a/pkgs/development/python-modules/l18n/default.nix
+++ b/pkgs/development/python-modules/l18n/default.nix
@@ -1,6 +1,4 @@
 { buildPythonPackage
-, django
-, fetchFromGitHub
 , fetchPypi
 , lib
 , pytz
@@ -18,6 +16,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pytz six ];
 
+  # tests are not included in sdist and building from source is none trivial
+  doCheck = false;
+
   pythonImportsCheck = [ "l18n" ];
 
   meta = with lib; {
