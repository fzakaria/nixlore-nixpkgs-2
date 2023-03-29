From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] grafana-loki,promtail: remove redundant `meta.platforms` and `doCheck`
Date: Wed, 29 Mar 2023 14:29:43 +0000
Message-ID: <223757.patch.cf0f78a24961@nixpkgs.nixlore.dev>
In-Reply-To: <223757@nixpkgs.nixlore.dev>
References: <223757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223757/commits/cf0f78a24961461369fb32b2d0b92c593dd1e18b
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

already set by `buildGoModule`
---
 pkgs/servers/monitoring/loki/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index 4f2b41a2d0e3..4249a1e179b5 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -12,9 +12,9 @@ buildGoModule rec {
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
     owner = "grafana";
     repo = "loki";
+    rev = "v${version}";
     hash = "sha256-RPa3G1zrWzunyQOdNUQ/dZGJ/7sh2OGvoEqeYaT7Qv0=";
   };
 
@@ -48,13 +48,10 @@ buildGoModule rec {
     "-X ${t}.Revision=unknown"
   ];
 
-  doCheck = true;
-
   meta = with lib; {
     description = "Like Prometheus, but for logs";
     license = with licenses; [ agpl3Only asl20 ];
     homepage = "https://grafana.com/oss/loki/";
     maintainers = with maintainers; [ willibutz globin mmahut indeednotjames ];
-    platforms = platforms.unix;
   };
 }
