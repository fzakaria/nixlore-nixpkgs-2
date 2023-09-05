From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: add libexecinfo on musl
Date: Tue, 05 Sep 2023 17:07:19 +0000
Message-ID: <253472.patch.682d759a6269@nixpkgs.nixlore.dev>
In-Reply-To: <253472@nixpkgs.nixlore.dev>
References: <253472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253472/commits/682d759a6269199a612ecec84c8cd6ddb58d133b
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hyprwm/hyprland/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
index 58eb191d03293..c2fce1ae6ad41 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
@@ -11,6 +11,7 @@
 , hyprland-protocols
 , jq
 , libdrm
+, libexecinfo
 , libinput
 , libxcb
 , libxkbcommon
@@ -96,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
       pciutils
       (wlroots.override { inherit enableNvidiaPatches; })
     ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [ libexecinfo ]
     ++ lib.optionals enableXWayland [ libxcb xcbutilwm xwayland ]
     ++ lib.optionals withSystemd [ systemd ];
 
