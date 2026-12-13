From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/80] prometheus-keylight-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:08 +0000
Message-ID: <601985.patch.4e9f0a8011f0@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/4e9f0a8011f0a2648d90cd2bb66828bf2b76efc5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-keylight-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-keylight-exporter/package.nix b/pkgs/by-name/pr/prometheus-keylight-exporter/package.nix
index fbc58de70143..de1d2d01a389 100644
--- a/pkgs/by-name/pr/prometheus-keylight-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-keylight-exporter/package.nix
@@ -20,6 +20,8 @@ buildGoModule rec {
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) keylight; };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/mdlayher/keylight_exporter";
     description = "Prometheus exporter for Elgato Key Light devices";
