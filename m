From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] auditwheel: fix undeclared unzip dependency
Date: Tue, 11 May 2021 17:07:20 +0000
Message-ID: <122607.patch.381ad9245e3f@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/381ad9245e3f76aa09ccdd062d7e3cb19466cc86
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/auditwheel/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
index 5d20ab0773bc..cc743f564645 100644
--- a/pkgs/tools/package-management/auditwheel/default.nix
+++ b/pkgs/tools/package-management/auditwheel/default.nix
@@ -1,6 +1,7 @@
 { lib
 , patchelf
 , python3
+, unzip
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -37,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   makeWrapperArgs = [
-    "--prefix" "PATH" ":" (lib.makeBinPath [ patchelf ])
+    "--prefix" "PATH" ":" (lib.makeBinPath [ patchelf unzip ])
   ];
 
   meta = with lib; {
