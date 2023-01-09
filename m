From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marksman: Use testers.testVersion
Date: Mon, 09 Jan 2023 06:51:54 +0000
Message-ID: <209836.patch.a5bb12924077@nixpkgs.nixlore.dev>
In-Reply-To: <209836@nixpkgs.nixlore.dev>
References: <209836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209836/commits/a5bb129240777830cd52e0a4fdf7e86de836a8ba
X-GitHub-Login: github-actions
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
