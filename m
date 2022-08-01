From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/48] SDL2: restore udev support by default on linux
Date: Mon, 01 Aug 2022 08:53:18 +0000
Message-ID: <184513.patch.f2790ac9b7f9@nixpkgs.nixlore.dev>
In-Reply-To: <184513@nixpkgs.nixlore.dev>
References: <184513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184513/commits/f2790ac9b7f979f3cb64276284ee00f635bad50f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was disabled seemingly by accident in 8abc1cccfbf5b72f90f71627f8a13ddccf4c3670

(cherry picked from commit 47c3a3e4407c765abcf891ef760a28b6661429f7)
---
 pkgs/development/libraries/SDL2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 0112748695ee..286ee52df902 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -29,7 +29,7 @@
 , libxkbcommon
 , dbusSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid
 , dbus
-, udevSupport ? false
+, udevSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid
 , udev
 , ibusSupport ? false
 , ibus
