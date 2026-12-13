From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/80] prometheus-nextcloud-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:49 +0000
Message-ID: <601985.patch.ef4b0e260653@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/ef4b0e2606531af255e65d64837b8e83ea140591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
index 28dfa1604780..750abfab047d 100644
--- a/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
@@ -20,6 +20,8 @@ buildGoModule rec {
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) nextcloud; };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Prometheus exporter for Nextcloud servers";
     homepage = "https://github.com/xperimental/nextcloud-exporter";
