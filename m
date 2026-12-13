From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/80] gs1200-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:21 +0000
Message-ID: <601985.patch.1665036f785b@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/1665036f785b81f33233574f55d8f11e6522c4d2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gs1200-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gs/gs1200-exporter/package.nix b/pkgs/by-name/gs/gs1200-exporter/package.nix
index 276a920dc40c..0e3ea9472e62 100644
--- a/pkgs/by-name/gs/gs1200-exporter/package.nix
+++ b/pkgs/by-name/gs/gs1200-exporter/package.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
     inherit (nixosTests) gs1200-exporter;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Prometheus exporter for Zyxel GS1200 switches";
     homepage = "https://github.com/robinelfrink/gs1200-exporter";
