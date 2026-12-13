From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/80] prometheus-haproxy-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:47 +0000
Message-ID: <601985.patch.4aa9f6250b80@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/4aa9f6250b806672f8ec3bdd3bbaefc32bd55255
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix b/pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix
index cd1df13263f3..fca74b46caa9 100644
--- a/pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-haproxy-exporter/package.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "HAProxy Exporter for the Prometheus monitoring system";
     mainProgram = "haproxy_exporter";
