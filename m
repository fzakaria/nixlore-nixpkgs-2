From: "Yipeng Sun" <syp@umd.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/science/misc/root/default.nix
Date: Thu, 27 Jan 2022 22:37:30 +0000
Message-ID: <157069.patch.5a0438f01e0a@nixpkgs.nixlore.dev>
In-Reply-To: <157069@nixpkgs.nixlore.dev>
References: <157069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157069/commits/5a0438f01e0a21a630ef7a8dd4f9446c0377c996
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/applications/science/misc/root/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 6b2be0667d39..f8037c01e087 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -176,7 +176,7 @@ stdenv.mkDerivation rec {
     for prog in rootbrowse rootcp rooteventselector rootls rootmkdir rootmv rootprint rootrm rootslimtree; do
       wrapProgram "$out/bin/$prog" \
         --set PYTHONPATH "$out/lib" \
-        --set LD_LIBRARY_PATH "$out/lib"
+        --set ${lib.optionalString stdenv.isDarwin "DY"}LD_LIBRARY_PATH "$out/lib"
     done
   '';
 
