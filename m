From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] auditwheel: add bzip2 & gnutar dependencies
Date: Tue, 11 May 2021 17:07:21 +0000
Message-ID: <122607.patch.00abc69da3e6@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/00abc69da3e6de7ad2cd6cf1ecacab350018ac79
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/auditwheel/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
index cc743f564645..7c633698e389 100644
--- a/pkgs/tools/package-management/auditwheel/default.nix
+++ b/pkgs/tools/package-management/auditwheel/default.nix
@@ -1,6 +1,8 @@
 { lib
+, bzip2
 , patchelf
 , python3
+, gnutar
 , unzip
 }:
 
@@ -38,7 +40,7 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   makeWrapperArgs = [
-    "--prefix" "PATH" ":" (lib.makeBinPath [ patchelf unzip ])
+    "--prefix" "PATH" ":" (lib.makeBinPath [ bzip2 gnutar patchelf unzip ])
   ];
 
   meta = with lib; {
