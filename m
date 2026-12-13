From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/80] chirpstack-gateway-bridge: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:56:57 +0000
Message-ID: <601985.patch.03ffde1734d2@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/03ffde1734d28c739658a8b0a887e794396f9e23
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-gateway-bridge/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chirpstack-gateway-bridge/package.nix b/pkgs/by-name/ch/chirpstack-gateway-bridge/package.nix
index 9b7a71a28ccf..d2ef6ce43c4d 100644
--- a/pkgs/by-name/ch/chirpstack-gateway-bridge/package.nix
+++ b/pkgs/by-name/ch/chirpstack-gateway-bridge/package.nix
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
   versionCheckProgramArg = "version";
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     "-skip=TestMQTTBackend" # Depends on external MQTT broker
   ];
