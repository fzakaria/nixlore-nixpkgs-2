From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/80] crawley: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:56:59 +0000
Message-ID: <601985.patch.558cc923fc09@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/558cc923fc09c3dfbf8830b11be308e94dc2b745
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crawley/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/crawley/package.nix b/pkgs/by-name/cr/crawley/package.nix
index 1ba0bb9c7dae..c26750550b11 100644
--- a/pkgs/by-name/cr/crawley/package.nix
+++ b/pkgs/by-name/cr/crawley/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
       --zsh <(echo "complete -o nospace -C $out/bin/crawley crawley")
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Unix-way web crawler";
     homepage = "https://github.com/s0rg/crawley";
