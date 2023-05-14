From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pyrosimple: 2.7.0 -> 2.8.0
Date: Sun, 14 May 2023 22:23:56 +0000
Message-ID: <231944.patch.5a1b0839ab55@nixpkgs.nixlore.dev>
In-Reply-To: <231944@nixpkgs.nixlore.dev>
References: <231944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231944/commits/5a1b0839ab550d7566c7a976e51249c41eea8a09
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/p2p/pyrosimple/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
index 15a9ce266e00..3fc4fcb3bd00 100644
--- a/pkgs/applications/networking/p2p/pyrosimple/default.nix
+++ b/pkgs/applications/networking/p2p/pyrosimple/default.nix
@@ -6,6 +6,7 @@
 , testers
 , fetchPypi
 , buildPythonPackage
+, poetry-core
 , bencode-py
 , apscheduler
 , jinja2
@@ -25,13 +26,14 @@
 
 let
   pname = "pyrosimple";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SMqzvTbWFHwnbMQ+6K0m1v+PybceQK5EHEuN8FB6SaU=";
+    hash = "sha256-K0QjEcGzROlSWuUHWqUbcOdKccrHex2SlwPAmsmIbaQ=";
   };
 
+  nativeBuildInputs = [ poetry-core ];
   propagatedBuildInputs = [
     bencode-py
     apscheduler
@@ -49,7 +51,9 @@ let
   ] ++ lib.optional withInotify inotify;
 
 in buildPythonPackage {
-  inherit pname version src propagatedBuildInputs;
+  inherit pname version src nativeBuildInputs propagatedBuildInputs;
+
+  format = "pyproject";
 
   passthru = {
     updateScript = nix-update-script { };
