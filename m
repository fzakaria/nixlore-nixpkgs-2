From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update pkgs/tools/package-management/auditwheel/default.nix
Date: Tue, 11 May 2021 17:07:18 +0000
Message-ID: <122607.patch.ce3fbf7c1de3@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/ce3fbf7c1de342b61cb8eca769c72ff8a6a243ca
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/package-management/auditwheel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
index ff7668264dbb..bf0d76290339 100644
--- a/pkgs/tools/package-management/auditwheel/default.nix
+++ b/pkgs/tools/package-management/auditwheel/default.nix
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   makeWrapperArgs = [
-    ''--prefix PATH : ${patchelf}/bin''
+    "--prefix" "PATH" ":" (lib.makeBinPath [ patchelf ])
   ];
 
   meta = with lib; {
