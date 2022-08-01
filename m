From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy: pin older emoji
Date: Mon, 01 Aug 2022 03:39:31 +0000
Message-ID: <184418.patch.76c2dc5a7d04@nixpkgs.nixlore.dev>
In-Reply-To: <184418@nixpkgs.nixlore.dev>
References: <184418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184418/commits/76c2dc5a7d045c04e0303d8cfbb0a115844e81dd
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy/default.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ntfy/default.nix b/pkgs/tools/misc/ntfy/default.nix
index d905c92438da..9d41613132c7 100644
--- a/pkgs/tools/misc/ntfy/default.nix
+++ b/pkgs/tools/misc/ntfy/default.nix
@@ -7,10 +7,22 @@
 let
   python = python39.override {
     packageOverrides = self: super: {
+      # emoji 2.0.0 has breaking changes
+      emoji = super.emoji.overridePythonAttrs (_: rec {
+        version = "1.7.0";
+        src = super.fetchPypi {
+          pname = "emoji";
+          inherit version;
+          hash = "sha256-ZcVFM+o8ePMNBykoiZhxX0GNdGfeiewlijHAzoZgodE=";
+        };
+      });
+
       ntfy-webpush = self.callPackage ./webpush.nix { };
     };
   };
-in python.pkgs.buildPythonApplication rec {
+
+in
+python.pkgs.buildPythonApplication rec {
   pname = "ntfy";
   version = "2.7.0";
 
@@ -28,8 +40,11 @@ in python.pkgs.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python.pkgs; [
-    requests ruamel-yaml appdirs
-    sleekxmpp dnspython
+    requests
+    ruamel-yaml
+    appdirs
+    sleekxmpp
+    dnspython
     emoji
     psutil
     matrix-client
