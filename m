From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pufferpanel: 2.6.7 -> 2.6.9
Date: Sun, 27 Aug 2023 10:20:38 +0000
Message-ID: <251756.patch.46c3bc73957c@nixpkgs.nixlore.dev>
In-Reply-To: <251756@nixpkgs.nixlore.dev>
References: <251756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251756/commits/46c3bc73957c72c1a567fb84a1887a1e96d8f444
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pufferpanel/default.nix | 55 +++++++++++++++-------------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
index d3420f90db543..2f56068df2521 100644
--- a/pkgs/servers/pufferpanel/default.nix
+++ b/pkgs/servers/pufferpanel/default.nix
@@ -1,41 +1,40 @@
 { lib
 , fetchFromGitHub
-, fetchpatch
-, applyPatches
 , buildGoModule
 , buildNpmPackage
 , makeWrapper
 , go-swag
 , nixosTests
+, testers
+, pufferpanel
 }:
 
 buildGoModule rec {
   pname = "pufferpanel";
-  version = "2.6.7";
-
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "PufferPanel";
-      repo = "PufferPanel";
-      rev = "v${version}";
-      hash = "sha256-ay9NNcK+6QFobe/rwtZF8USl0vMbDZBg5z57fjA5VLw=";
-    };
-    patches = [
-      # Bump sha1cd package, otherwise i686-linux fails to build.
-      ./bump-sha1cd.patch
-
-      # Seems to be an anti-feature. Startup is the only place where user/group is
-      # hardcoded and checked.
-      #
-      # There is no technical reason PufferPanel cannot run as a different user,
-      # especially for simple commands like `pufferpanel version`.
-      ./disable-group-checks.patch
-
-      # Some tests do not have network requests stubbed :(
-      ./skip-network-tests.patch
-    ];
+  version = "2.6.9";
+
+  src = fetchFromGitHub {
+    owner = "PufferPanel";
+    repo = "PufferPanel";
+    rev = "v${version}";
+    hash = "sha256-+ZZUoqCiSbrkaeYrm9X8SuX0INsGFegQNwa3WjBvgHQ=";
   };
 
+  patches = [
+    # Bump sha1cd package, otherwise i686-linux fails to build.
+    ./bump-sha1cd.patch
+
+    # Seems to be an anti-feature. Startup is the only place where user/group is
+    # hardcoded and checked.
+    #
+    # There is no technical reason PufferPanel cannot run as a different user,
+    # especially for simple commands like `pufferpanel version`.
+    ./disable-group-checks.patch
+
+    # Some tests do not have network requests stubbed :(
+    ./skip-network-tests.patch
+  ];
+
   ldflags = [
     "-s"
     "-w"
@@ -58,7 +57,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ makeWrapper go-swag ];
 
-  vendorHash = "sha256-Esfk7SvqiWeiobXSI+4wYVEH9yVkB+rO7bxUQ5TzvG4=";
+  vendorHash = "sha256-402ND99FpU+zNV1e5Th1+aZKok49cIEdpPPLLfNyL3E=";
   proxyVendor = true;
 
   # Generate code for Swagger documentation endpoints (see web/swagger/docs.go).
@@ -91,6 +90,10 @@ buildGoModule rec {
 
   passthru.tests = {
     inherit (nixosTests) pufferpanel;
+    version = testers.testVersion {
+      package = pufferpanel;
+      command = "${pname} version";
+    };
   };
 
   meta = with lib; {
