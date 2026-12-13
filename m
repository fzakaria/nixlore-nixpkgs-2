From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/80] alertmanager-gotify-bridge: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:56:50 +0000
Message-ID: <601985.patch.8e823a8c0023@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/8e823a8c00236e77bcee82e45e07ad6ebf9cee1a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alertmanager-gotify-bridge/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
index d53e3844ec1f..34a09aecf0e1 100644
--- a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
+++ b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Bridge between Prometheus AlertManager and a Gotify server";
     homepage = "https://github.com/DRuggeri/alertmanager_gotify_bridge";
