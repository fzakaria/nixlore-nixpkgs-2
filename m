From: "William Kral" <william.kral@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.irc: fix build
Date: Fri, 18 Sep 2020 21:57:25 +0000
Message-ID: <98236.patch.fc18eddeefab@nixpkgs.nixlore.dev>
In-Reply-To: <98236@nixpkgs.nixlore.dev>
References: <98236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98236/commits/fc18eddeefabd297468a5370ae57b3a02ef299c2
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7567bd6d89653e9cf275a803d9de4dbe059121a1)
---
 pkgs/development/python-modules/irc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/irc/default.nix b/pkgs/development/python-modules/irc/default.nix
index 9bd2b4ab2882..bc87015f1046 100644
--- a/pkgs/development/python-modules/irc/default.nix
+++ b/pkgs/development/python-modules/irc/default.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchPypi, isPy3k
 , six, jaraco_logging, jaraco_text, jaraco_stream, pytz, jaraco_itertools
-, setuptools_scm, jaraco_collections, importlib-metadata
+, setuptools_scm, jaraco_collections, importlib-metadata, toml
 }:
 
 buildPythonPackage rec {
@@ -16,6 +16,8 @@ buildPythonPackage rec {
 
   doCheck = false;
 
+  pythonImportsCheck = [ "irc" ];
+
   nativeBuildInputs = [ setuptools_scm ];
   propagatedBuildInputs = [
     six
@@ -26,6 +28,7 @@ buildPythonPackage rec {
     pytz
     jaraco_itertools
     jaraco_collections
+    toml
   ];
 
   meta = with lib; {
