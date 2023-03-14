From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factorio: Add Wayland support
Date: Tue, 14 Mar 2023 15:19:10 +0000
Message-ID: <221180.patch.48e1caf8057c@nixpkgs.nixlore.dev>
In-Reply-To: <221180@nixpkgs.nixlore.dev>
References: <221180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221180/commits/48e1caf8057c0883e9fde85f66d288d0aba7a8bd
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factorio 1.1.77 adds Wayland support, so make the necessary libs
available.

https://forums.factorio.com/viewtopic.php?p=582261
---
 pkgs/games/factorio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 5706c2228435..97df1c6c249b 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -12,10 +12,12 @@
 , libXinerama
 , libXrandr
 , libpulseaudio
+, libxkbcommon
 , makeDesktopItem
 , makeWrapper
 , releaseType
 , stdenv
+, wayland
 
 , mods ? [ ]
 , mods-dat ? null
@@ -217,6 +219,8 @@ let
         libXinerama
         libXrandr
         libpulseaudio
+        libxkbcommon
+        wayland
       ];
 
       installPhase = base.installPhase + ''
