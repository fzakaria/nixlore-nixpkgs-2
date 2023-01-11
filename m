From: "Stanislav Asunkin" <1353637+stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marksman: don't use deprecated alias
Date: Wed, 11 Jan 2023 07:34:39 +0000
Message-ID: <210168.patch.175396e77d88@nixpkgs.nixlore.dev>
In-Reply-To: <210168@nixpkgs.nixlore.dev>
References: <210168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210168/commits/175396e77d8889ad6848f6e85030129241d22f13
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/marksman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
index 4ed6c40e66fd..aa3b29275132 100644
--- a/pkgs/development/tools/marksman/default.nix
+++ b/pkgs/development/tools/marksman/default.nix
@@ -3,7 +3,7 @@
 , buildDotnetModule
 , dotnetCorePackages
 , marksman
-, testVersion
+, testers
 }:
 
 buildDotnetModule rec {
@@ -34,7 +34,7 @@ buildDotnetModule rec {
 
   passthru = {
     updateScript = ./update.sh;
-    tests.version = testVersion {
+    tests.version = testers.testVersion {
       package = marksman;
       command = "marksman --version";
     };
