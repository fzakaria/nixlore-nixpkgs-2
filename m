From: "TarCV" <tarcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mullvad.openvpn-mullvad: Move hooks to nativeBuildInputs
Date: Fri, 21 Jul 2023 09:38:59 +0000
Message-ID: <244642.patch.760e13660085@nixpkgs.nixlore.dev>
In-Reply-To: <244642@nixpkgs.nixlore.dev>
References: <244642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244642/commits/760e13660085b46063f8a40cfd5b761cd44500da
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a172885e8f0382fe37921701fd435f6b21d89f5b)
---
 pkgs/applications/networking/mullvad/openvpn.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mullvad/openvpn.nix b/pkgs/applications/networking/mullvad/openvpn.nix
index c4ed6e3f6c97..3d290d49ec8c 100644
--- a/pkgs/applications/networking/mullvad/openvpn.nix
+++ b/pkgs/applications/networking/mullvad/openvpn.nix
@@ -22,9 +22,12 @@ openvpn.overrideAttrs (oldAttrs:
       sha256 = "sha256-6+yTMmPJhQ72984SXi8iIUvmCxy7jM/xiJJkP+CDro8=";
     };
 
-    buildInputs = oldAttrs.buildInputs or [ ] ++ [
+    nativeBuildInputs = oldAttrs.nativeBuildInputs or [ ] ++ [
       autoreconfHook
-      iproute2
+    ];
+
+    buildInputs = oldAttrs.buildInputs or [ ] ++ [
+       iproute2
     ];
 
     configureFlags = oldAttrs.configureFlags  or [ ] ++ [
