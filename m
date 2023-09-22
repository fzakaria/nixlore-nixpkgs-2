From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] promtail: do not set CGO_ENABLED explicitly
Date: Fri, 22 Sep 2023 20:44:04 +0000
Message-ID: <256761.patch.1314f154ee1b@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761/commits/1314f154ee1b612dc4e573bfcc258890361d97a3
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/loki/promtail.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/promtail.nix b/pkgs/servers/monitoring/loki/promtail.nix
index e8539ee60a32..f5591bdffddf 100644
--- a/pkgs/servers/monitoring/loki/promtail.nix
+++ b/pkgs/servers/monitoring/loki/promtail.nix
@@ -1,7 +1,6 @@
 { lib, grafana-loki }:
 
-grafana-loki.overrideAttrs (o: {
+grafana-loki.overrideAttrs (prev: {
   pname = "promtail";
   subPackages = ["clients/cmd/promtail"];
-  CGO_ENABLED = 1;
 })
