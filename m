From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/80] mullvad-compass: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:36 +0000
Message-ID: <601985.patch.1aa8ff6bbcd3@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/1aa8ff6bbcd368e36a39dc88974bf876e8703dd1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-compass/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mu/mullvad-compass/package.nix b/pkgs/by-name/mu/mullvad-compass/package.nix
index f4bff4938257..0c1a78c8b9f1 100644
--- a/pkgs/by-name/mu/mullvad-compass/package.nix
+++ b/pkgs/by-name/mu/mullvad-compass/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Find the best Mullvad VPN server to connect to";
     homepage = "https://github.com/Ch00k/mullvad-compass";
