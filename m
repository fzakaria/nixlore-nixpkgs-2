From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waypaper: cleanup unused dep and sort meta
Date: Mon, 11 Sep 2023 20:48:28 +0000
Message-ID: <254626.patch.f3330306db13@nixpkgs.nixlore.dev>
In-Reply-To: <254626@nixpkgs.nixlore.dev>
References: <254626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254626/commits/f3330306db13e44c4de99892b4b60cd39e119db9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waypaper/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
index 443c98053d6a..cb4eb9b73538 100644
--- a/pkgs/applications/misc/waypaper/default.nix
+++ b/pkgs/applications/misc/waypaper/default.nix
@@ -1,8 +1,7 @@
 { lib
-, python3
 , fetchFromGitHub
 , gobject-introspection
-, gtk3
+, python3
 , wrapGAppsHook
 }:
 
@@ -38,13 +37,13 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     changelog = "https://github.com/anufrievroman/waypaper/releases/tag/${version}";
     description = "GUI wallpaper setter for Wayland-based window managers";
+    homepage = "https://github.com/anufrievroman/waypaper";
+    license = licenses.gpl3Only;
     longDescription = ''
       GUI wallpaper setter for Wayland-based window managers that works as a frontend for popular backends like swaybg and swww.
 
       If wallpaper does not change, make sure that swaybg or swww is installed.
     '';
-    homepage = "https://github.com/anufrievroman/waypaper";
-    license = licenses.gpl3Only;
     mainProgram = "waypaper";
     maintainers = with maintainers; [ totalchaos ];
     platforms = platforms.linux;
