From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/80] exoscale-cli: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:05 +0000
Message-ID: <601985.patch.66e41ef4fd7c@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/66e41ef4fd7cdc9bb45d1a61d854e0c063fcfcaa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exoscale-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/exoscale-cli/package.nix b/pkgs/by-name/ex/exoscale-cli/package.nix
index 8b68bc8c26b2..67be99976c73 100644
--- a/pkgs/by-name/ex/exoscale-cli/package.nix
+++ b/pkgs/by-name/ex/exoscale-cli/package.nix
@@ -51,6 +51,8 @@ buildGoModule (finalAttrs: {
     installShellCompletion --cmd exo --bash bash_completion --zsh zsh_completion
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Command-line tool for everything at Exoscale: compute, storage, dns";
     homepage = "https://github.com/exoscale/cli";
