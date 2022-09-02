From: "Jacob Birkett" <spikespaz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix missing meta.mainProgram
Date: Fri, 02 Sep 2022 12:16:21 +0000
Message-ID: <189448.patch.44934bb09339@nixpkgs.nixlore.dev>
In-Reply-To: <189448@nixpkgs.nixlore.dev>
References: <189448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189448/commits/44934bb09339a2e0f54fa67afdc9b8879c96d9b1
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/idle.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/sway/idle.nix b/pkgs/applications/window-managers/sway/idle.nix
index 97e3febc7b94..52a17ada6f18 100644
--- a/pkgs/applications/window-managers/sway/idle.nix
+++ b/pkgs/applications/window-managers/sway/idle.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
       Sway's idle management daemon. It is compatible with any Wayland
       compositor which implements the KDE idle protocol.
     '';
+    mainProgram = "swayidle";
     inherit (src.meta) homepage;
     license = licenses.mit;
     platforms = platforms.linux;
