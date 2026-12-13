From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/80] prometheus-apcupsd-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:05 +0000
Message-ID: <601985.patch.b6c4a0af587c@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/b6c4a0af587c30c59383b46a3bafffdd86298917
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix b/pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix
index c7b8de5c3951..484036d35592 100644
--- a/pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-apcupsd-exporter/package.nix
@@ -20,6 +20,8 @@ buildGoModule rec {
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) apcupsd; };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Provides a Prometheus exporter for the apcupsd Network Information Server (NIS)";
     mainProgram = "apcupsd_exporter";
