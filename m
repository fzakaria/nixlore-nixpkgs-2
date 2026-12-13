From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/80] webhook: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:03 +0000
Message-ID: <601985.patch.a6d66953aed7@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/a6d66953aed73108a3e426c264a00ea3ac989e40
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webhook/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/webhook/package.nix b/pkgs/by-name/we/webhook/package.nix
index 7c08e27406cc..800a089ef57e 100644
--- a/pkgs/by-name/we/webhook/package.nix
+++ b/pkgs/by-name/we/webhook/package.nix
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     tests = { inherit (nixosTests) webhook; };
     updateScript = nix-update-script { };
