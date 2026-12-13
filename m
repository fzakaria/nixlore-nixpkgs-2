From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/80] tscli: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:01 +0000
Message-ID: <601985.patch.818992d59fd0@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/818992d59fd00bf8aa4f56977c633fea3e3d9fda
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tscli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ts/tscli/package.nix b/pkgs/by-name/ts/tscli/package.nix
index f4a475155e76..b2a4c855b1b1 100644
--- a/pkgs/by-name/ts/tscli/package.nix
+++ b/pkgs/by-name/ts/tscli/package.nix
@@ -32,6 +32,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/tscli -k XXX completion zsh)
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "CLI tool to interact with the Tailscale API";
     homepage = "https://github.com/jaxxstorm/tscli";
