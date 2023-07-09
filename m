From: "TarCV" <tarcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mullvad.openvpn-mullvad: Move hooks to nativeBuildInputs
Date: Sun, 09 Jul 2023 01:50:56 +0000
Message-ID: <242385.patch.a172885e8f03@nixpkgs.nixlore.dev>
In-Reply-To: <242385@nixpkgs.nixlore.dev>
References: <242385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242385/commits/a172885e8f0382fe37921701fd435f6b21d89f5b
X-GitHub-Login: TarCV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
