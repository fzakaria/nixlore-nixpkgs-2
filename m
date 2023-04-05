From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Fix DISABLE_UPDATE_CHECKER environment variable
Date: Wed, 05 Apr 2023 19:16:13 +0000
Message-ID: <224858.patch.851287a149b7@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/851287a149b70392a47fe02e8c1c1e198ff119ed
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalingo/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
index 74e3a4944880..e5da9352812d 100644
--- a/pkgs/development/tools/scalingo/default.nix
+++ b/pkgs/development/tools/scalingo/default.nix
@@ -5,16 +5,12 @@ buildGoModule rec {
   version = "1.28.2";
 
   src = fetchFromGitHub {
-    owner = "Scalingo";
+    owner = pname;
     repo = "cli";
     rev = version;
     sha256 = "sha256-dMiOGPQ2wodVdB43Sk3GfEFYIU/W2K9DG/4hhVxb1fs=";
   };
 
-  preConfigure = ''
-    export HOME=$TMPDIR
-  '';
-
   vendorHash = null;
 
   ldflags = [
@@ -22,7 +18,9 @@ buildGoModule rec {
     "-s"
   ];
 
-  DISABLE_UPDATE_CHECKER = "true";
+  preConfigure = ''
+    export HOME=$TMPDIR
+  '';
 
   meta = with lib; {
     description = "Command Line client for Scalingo PaaS";
