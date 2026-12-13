From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/80] prometheus-json-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:07 +0000
Message-ID: <601985.patch.c4b66b971e7e@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/c4b66b971e7e323c7e4dbfd015c65056cc1188d0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-json-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-json-exporter/package.nix b/pkgs/by-name/pr/prometheus-json-exporter/package.nix
index ea64ca3f20cc..fa7264cd6346 100644
--- a/pkgs/by-name/pr/prometheus-json-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-json-exporter/package.nix
@@ -20,6 +20,8 @@ buildGoModule rec {
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) json; };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Prometheus exporter which scrapes remote JSON by JSONPath";
     homepage = "https://github.com/prometheus-community/json_exporter";
