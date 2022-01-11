From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/elasticsearch: fix postStart to allow non-localhost listenAddress
Date: Tue, 11 Jan 2022 21:20:57 +0000
Message-ID: <154655.patch.fe3f0be8eb8c@nixpkgs.nixlore.dev>
In-Reply-To: <154655@nixpkgs.nixlore.dev>
References: <154655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154655/commits/fe3f0be8eb8ce74c52fca4f95cc352040402c0ca
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this fix, if the listenAddress is set to something else than 127.0.0.1,
the service fails to detect that Elasticsearch has properly started and stop.

(cherry picked from commit 40fb59cfc389d1726dcbf72f4fcd2cfbefcf960c)
---
 nixos/modules/services/search/elasticsearch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 6df147be0c49..98c35a7ec84b 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -204,7 +204,7 @@ in
       postStart = ''
         # Make sure elasticsearch is up and running before dependents
         # are started
-        while ! ${pkgs.curl}/bin/curl -sS -f http://localhost:${toString cfg.port} 2>/dev/null; do
+        while ! ${pkgs.curl}/bin/curl -sS -f http://${cfg.listenAddress}:${toString cfg.port} 2>/dev/null; do
           sleep 1
         done
       '';
