From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/80] tinfoil-cli: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:59 +0000
Message-ID: <601985.patch.5320fc10e6ce@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/5320fc10e6cecb20563430b17cf5b4cc76b69c5b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinfoil-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tinfoil-cli/package.nix b/pkgs/by-name/ti/tinfoil-cli/package.nix
index 87cd3b02c8a1..8af3d4024430 100644
--- a/pkgs/by-name/ti/tinfoil-cli/package.nix
+++ b/pkgs/by-name/ti/tinfoil-cli/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-VyZfBhmbH8PiY4RE7e6XFrYztSRzFo3BzFFcf4QcU34=";
 
+  __darwinAllowLocalNetworking = true;
+
   # The attestation test requires internet access
   checkFlags = [ "-skip=TestAttestationVerifySEV" ];
 
