From: "lunik1" <13547699+lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] Update pkgs/misc/emulators/ppsspp/default.nix
Date: Thu, 01 Jul 2021 06:22:31 +0000
Message-ID: <128850.patch.b682bf289239@nixpkgs.nixlore.dev>
In-Reply-To: <128850@nixpkgs.nixlore.dev>
References: <128850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128850/commits/b682bf2892391a92aa0454c119358d9f0f8e56c5
X-GitHub-Login: heisenberg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit 89cbb28f64b3406164e61cd1fcd7504a89b6e8fd)
---
 pkgs/misc/emulators/ppsspp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
index cadbbd3810d9..124b8cb8e690 100644
--- a/pkgs/misc/emulators/ppsspp/default.nix
+++ b/pkgs/misc/emulators/ppsspp/default.nix
@@ -28,8 +28,9 @@ mkDerivation rec {
   };
 
   patches = [
+     # fix compability with ffmpeg 4.4, remove on next release after 1.11
     (fetchpatch {
-      name = "fix_ffmpeg_4.4.patch"; # to be removed with next release
+      name = "fix_ffmpeg_4.4.patch";
       url = "https://patch-diff.githubusercontent.com/raw/hrydgard/ppsspp/pull/14176.patch";
       sha256 = "sha256-ecDoOydaLfL6+eFpahcO1TnRl866mZZVHlr6Qrib1mo=";
     })
