From: "Martin" <stackshadow@evilbrain.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gocyclo: update to 0.3.1 and switch back to original repo
Date: Mon, 08 Nov 2021 19:48:56 +0000
Message-ID: <145102.patch.d99173eaa8b2@nixpkgs.nixlore.dev>
In-Reply-To: <145102@nixpkgs.nixlore.dev>
References: <145102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145102/commits/d99173eaa8b22534b0a4b9eedae298d2ab1194a1
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gocyclo/default.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/gocyclo/default.nix b/pkgs/development/tools/gocyclo/default.nix
index d11cf609328d..25148cf6cfe3 100644
--- a/pkgs/development/tools/gocyclo/default.nix
+++ b/pkgs/development/tools/gocyclo/default.nix
@@ -1,26 +1,24 @@
-{ buildGoPackage
-, lib
-, fetchFromGitHub
-}:
+{ buildGoPackage, lib, fetchFromGitHub }:
 
 buildGoPackage rec {
-  pname = "gocyclo-unstable";
-  version = "2015-02-08";
-  rev = "aa8f8b160214d8dfccfe3e17e578dd0fcc6fede7";
+  pname = "gocyclo";
+  version = "0.3.1";
+  rev = "v${version}";
 
-  goPackagePath = "github.com/alecthomas/gocyclo";
+  goPackagePath = "github.com/fzipp/gocyclo";
 
   src = fetchFromGitHub {
     inherit rev;
 
-    owner = "alecthomas";
+    owner = "fzipp";
     repo = "gocyclo";
-    sha256 = "094rj97q38j53lmn2scshrg8kws8c542yq5apih1ahm9wdkv8pxr";
+    sha256 = "1rimdrhmy6nkzh7ydpx6139hh9ml6rdqg5gvkpy2l1x9mhanvan0";
   };
 
   meta = with lib; {
-    description = "Calculate cyclomatic complexities of functions in Go source code";
-    homepage = "https://github.com/alecthomas/gocyclo";
+    description =
+      "Calculate cyclomatic complexities of functions in Go source code";
+    homepage = "https://github.com/fzipp/gocyclo";
     license = licenses.bsd3;
     maintainers = with maintainers; [ kalbasit ];
     platforms = platforms.linux ++ platforms.darwin;
