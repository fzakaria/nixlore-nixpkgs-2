From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/80] goatcounter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:13 +0000
Message-ID: <601985.patch.e59fdd1f9ee1@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/e59fdd1f9ee1233bdf75a4b75fcbee13b99fe410
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goatcounter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/goatcounter/package.nix b/pkgs/by-name/go/goatcounter/package.nix
index 4518214d6d2f..a0fd37cacb41 100644
--- a/pkgs/by-name/go/goatcounter/package.nix
+++ b/pkgs/by-name/go/goatcounter/package.nix
@@ -42,6 +42,8 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Easy web analytics. No tracking of personal data";
     changelog = "https://github.com/arp242/goatcounter/releases/tag/${finalAttrs.src.rev}";
