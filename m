From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/80] prometheus-fastly-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:46 +0000
Message-ID: <601985.patch.1f5591cfeb56@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/1f5591cfeb56f6841dfa04a384c06ae06ff61e6a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-fastly-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
index 349ca3115b83..2355bd86aaf4 100644
--- a/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-fastly-exporter/package.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
     inherit (nixosTests.prometheus-exporters) fastly;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Prometheus exporter for the Fastly Real-time Analytics API";
     homepage = "https://github.com/fastly/fastly-exporter";
