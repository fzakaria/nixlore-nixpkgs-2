From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Sun, 01 May 2022 18:54:20 +0000
Message-ID: <171160.patch.2ab5e37c8df0@nixpkgs.nixlore.dev>
In-Reply-To: <171160@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160/commits/2ab5e37c8df0dc5dbf5ec03e34a9d34c51a8a3d9
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: P. <WolfangAukang@users.noreply.github.com>
---
 pkgs/applications/misc/rofi-rbw/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
index c9489e4918ea..bcfea1724a5a 100644
--- a/pkgs/applications/misc/rofi-rbw/default.nix
+++ b/pkgs/applications/misc/rofi-rbw/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonApplication, fetchFromGitHub, configargparse, }:
+{ lib, buildPythonApplication, fetchFromGitHub, configargparse }:
 
 buildPythonApplication rec {
   pname = "rofi-rbw";
@@ -12,8 +12,9 @@ buildPythonApplication rec {
     hash = "sha256-1RDwb8lKls6+X/XtARbi4F7sK4nT03Iy3Wb9N1LEa5o=";
   };
 
-  pythonImportsCheck = [ "rofi_rbw" ];
   propagatedBuildInputs = [ configargparse ];
+  
+  pythonImportsCheck = [ "rofi_rbw" ];  
 
   meta = with lib; {
     description = "Rofi frontend for Bitwarden";
