From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypr: unstable-2022-05-25 -> unstable-2023-01-26
Date: Tue, 14 Mar 2023 02:07:59 +0000
Message-ID: <221103.patch.8df2011f57dd@nixpkgs.nixlore.dev>
In-Reply-To: <221103@nixpkgs.nixlore.dev>
References: <221103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221103/commits/8df2011f57dd74a4e94feb0c1394c4076705c412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hypr/default.nix   | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hypr/default.nix b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
index 1450807c6709..292894b47a01 100644
--- a/pkgs/applications/window-managers/hyprwm/hypr/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
@@ -20,28 +20,19 @@
 , xmodmap
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (self: {
   pname = "hypr";
-  version = "unstable-2022-05-25";
+  version = "unstable-2023-01-26";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "Hypr";
-    rev = "3e3d943c446ae77c289611a1a875c8dff8883c1e";
-    hash = "sha256-lyaGGm53qxg7WVoFxZ7kerLe12P1N3JbN8nut6oZS50=";
+    rev = "af4641847b578b233a6f06806f575b3f320d74da";
+    hash = "sha256-FUKR5nceEhm9GWa61hHO8+y4GBz7LYKXPB0OpQcQ674=";
   };
 
   patches = [
     ./000-dont-set-compiler.diff
-    # TODO: remove on next release
-    (fetchpatch {
-      url = "https://github.com/hyprwm/Hypr/commit/08d6af2caf882247943f0e8518ad782f35d1aba4.patch";
-      sha256 = "sha256-WjR12ZH8CE+l9xSeQUAPYW5r5HzoPpod5YqDPJTdTY8=";
-    })
-    (fetchpatch {
-      url = "https://github.com/hyprwm/Hypr/commit/7512a3ab91865b1e11b8c4a9dfdffb25c2b153de.patch";
-      sha256 = "sha256-0Hq5n115z0U44op7A1FO9tUOeMEPV0QgD5E5zcmend0=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -81,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = with lib; {
-    inherit (finalAttrs.src.meta) homepage;
+    inherit (self.src.meta) homepage;
     description = "A tiling X11 window manager written in modern C++";
     license = licenses.bsd3;
     maintainers = with maintainers; [ AndersonTorres ];
