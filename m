From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wkhtmltopdf-bin: runHook pre/post install phases
Date: Wed, 13 Jul 2022 22:00:56 +0000
Message-ID: <181407.patch.19603a74aabd@nixpkgs.nixlore.dev>
In-Reply-To: <181407@nixpkgs.nixlore.dev>
References: <181407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181407/commits/19603a74aabdda566be3f21efc8daee020b276b9
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wkhtmltopdf-bin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
index 166df83b63f7..6f41f2826b2d 100644
--- a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
@@ -33,8 +33,10 @@ let
     '';
 
     installPhase = ''
+      runHook preInstall
       mkdir -p $out
       cp -r bin include lib share $out/
+      runHook postInstall
     '';
   };
 
@@ -64,8 +66,10 @@ let
     unpackPhase = "tar -xf $src";
 
     installPhase = ''
+      runHook preInstall
       mkdir -p $out
       cp -r usr/bin usr/include usr/lib usr/share $out/
+      runHook postInstall
     '';
   };
 in
