From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] grafana-loki,promtail: remove unnecessary go 1.19 pin since v2.7.4
Date: Wed, 29 Mar 2023 14:29:40 +0000
Message-ID: <223757.patch.b6cd53d22d0c@nixpkgs.nixlore.dev>
In-Reply-To: <223757@nixpkgs.nixlore.dev>
References: <223757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223757/commits/b6cd53d22d0cfe61afc957c7cdd0575651cbd99b
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have slipped through #219885 (a119b197e068a518dc6f4d048b9166b520c94b6f)

See https://github.com/grafana/loki/releases/tag/v2.7.4
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fefc525beaa..272cbe003c2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24831,9 +24831,7 @@ with pkgs;
     buildGoModule = buildGo119Module; # nixosTests.grafana-agent go 1.20 failure
   };
 
-  grafana-loki = callPackage ../servers/monitoring/loki {
-    buildGoModule = buildGo119Module; # nixosTests.loki go 1.20 failure
-  };
+  grafana-loki = callPackage ../servers/monitoring/loki { };
   promtail = callPackage ../servers/monitoring/loki/promtail.nix { };
 
   mimir = callPackage ../servers/monitoring/mimir { };
