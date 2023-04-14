From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mangohud: add update script
Date: Fri, 14 Apr 2023 15:50:54 +0000
Message-ID: <226170.patch.a98e3adeeb18@nixpkgs.nixlore.dev>
In-Reply-To: <226170@nixpkgs.nixlore.dev>
References: <226170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226170/commits/a98e3adeeb186033883d5d737b07af34ebafd622
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mangohud/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 665118808c19..734f504caad3 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -30,6 +30,7 @@
 , nlohmann_json
 , xorg
 , gamescopeSupport ? true # build mangoapp and mangohudctl
+, nix-update-script
 }:
 
 let
@@ -186,6 +187,8 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix XDG_DATA_DIRS : "$out/share"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A Vulkan and OpenGL overlay for monitoring FPS, temperatures, CPU/GPU load and more";
     homepage = "https://github.com/flightlessmango/MangoHud";
