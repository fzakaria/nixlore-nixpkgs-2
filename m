From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/80] oauth2-proxy: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:38 +0000
Message-ID: <601985.patch.221099ef0926@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/221099ef0926681d41d7ba341edb86fd0f4b610d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oauth2-proxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 82423e9c3d75..037f5fdabce2 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -24,6 +24,8 @@ buildGoModule rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Reverse proxy that provides authentication with Google, GitHub, or other providers";
     homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
