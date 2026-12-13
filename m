From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/80] dependency-track-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:01 +0000
Message-ID: <601985.patch.52316d9f3d5d@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/52316d9f3d5d04918e2234e1a6ee9c26ed40f644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dependency-track-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/dependency-track-exporter/package.nix b/pkgs/by-name/de/dependency-track-exporter/package.nix
index 3ba9ed5ef228..cd6e20eacb55 100644
--- a/pkgs/by-name/de/dependency-track-exporter/package.nix
+++ b/pkgs/by-name/de/dependency-track-exporter/package.nix
@@ -24,6 +24,8 @@ buildGoModule (finalAttrs: {
     "-X=github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Helper to export Prometheus metrics for Dependency-Track";
     homepage = "https://github.com/jetstack/dependency-track-exporter";
