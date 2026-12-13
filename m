From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] centrifugo: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:01:53 +0000
Message-ID: <601987.patch.e4c0dca61b6a@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/e4c0dca61b6aa7db087020dfa98cbb4ea267b46e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/centrifugo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ce/centrifugo/package.nix b/pkgs/by-name/ce/centrifugo/package.nix
index 23510fcf85ee..ad91bc2a803d 100644
--- a/pkgs/by-name/ce/centrifugo/package.nix
+++ b/pkgs/by-name/ce/centrifugo/package.nix
@@ -39,6 +39,8 @@ buildGoModule (finalAttrs: {
     "./internal/gen/api"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     updateScript = nix-update-script { };
     tests = {
