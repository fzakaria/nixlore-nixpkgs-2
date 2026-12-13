From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/80] ketch: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:27 +0000
Message-ID: <601985.patch.8f39af40c973@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/8f39af40c973d2f9df2d64c971a5c18c1f0a8444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/ketch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
index e3274efea44f..f9f99d0f7f70 100644
--- a/pkgs/by-name/ke/ketch/package.nix
+++ b/pkgs/by-name/ke/ketch/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
     "-X github.com/1broseidon/ketch/cmd.version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   # fixes failing test https://github.com/1broseidon/ketch/blob/3722f58c1ff5c6b14b687ca3f925587996033536/cmd/config_golden_test.go#L33
   # precedent: https://github.com/NixOS/nixpkgs/blob/bbc4e5521d1a4c19312d0ada5ac3e5c214ea0fa0/pkgs/by-name/gr/grype/package.nix#L80
   preCheck = ''
