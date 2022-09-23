From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrscope: fix build
Date: Fri, 23 Sep 2022 12:09:26 +0000
Message-ID: <192604.patch.9dc1fa378700@nixpkgs.nixlore.dev>
In-Reply-To: <192604@nixpkgs.nixlore.dev>
References: <192604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192604/commits/9dc1fa3787009c1b03b9fb30f8eb08a2b9b5ab84
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/corrscope/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
index 1c7855c7c073..c254ab6957d9 100644
--- a/pkgs/applications/video/corrscope/default.nix
+++ b/pkgs/applications/video/corrscope/default.nix
@@ -19,7 +19,10 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     sha256 = "1wdla4ryif1ss37aqi61lcvzddvf568wyh5s3xv1lrryh4al9vpd";
   };
 
+  pythonRelaxDeps = [ "attrs" ];
+
   nativeBuildInputs = [
+    python3Packages.pythonRelaxDepsHook
     wrapQtAppsHook
   ] ++ (with python3Packages; [
     poetry-core
