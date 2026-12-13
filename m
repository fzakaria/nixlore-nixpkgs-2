From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/80] chirpstack-fuota-server: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:56:56 +0000
Message-ID: <601985.patch.3aa6b0ace3c5@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/3aa6b0ace3c5d41400ddc0f38777e5ea2de8adb6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-fuota-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
index 071ef303db72..5478da15b1a5 100644
--- a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
+++ b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
   versionCheckProgramArg = "version";
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     "-skip=TestStorage" # Depends on external database server
   ];
