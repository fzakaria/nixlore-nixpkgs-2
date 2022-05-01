From: "f0x52" <f0x@cthu.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fortune: refactor remove other offensive quotes
Date: Sun, 01 May 2022 16:20:12 +0000
Message-ID: <171153.patch.35d0e90d96cc@nixpkgs.nixlore.dev>
In-Reply-To: <171153@nixpkgs.nixlore.dev>
References: <171153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171153/commits/35d0e90d96cca3c236195dedf274c76329b5708a
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fortune/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 8b85b7e15e43..659a38017f3d 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation rec {
      my_exe(
     --
   '') ];
+  
+  postFixup = ''
+    rm -f $out/share/fortunes/men-women*
+  '';
 
   meta = with lib; {
     mainProgram = "fortune";
