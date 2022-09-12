From: "David Tchekachev" <contact@tchekda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird-lg: fix proxy service script
Date: Mon, 12 Sep 2022 09:17:37 +0000
Message-ID: <190901.patch.218eae78582a@nixpkgs.nixlore.dev>
In-Reply-To: <190901@nixpkgs.nixlore.dev>
References: <190901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190901/commits/218eae78582ae146ca7529ce735d0b5018d3dad6
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bird-lg.nix | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
index 11cfe3e7ec01..fff59c2c203c 100644
--- a/nixos/modules/services/networking/bird-lg.nix
+++ b/nixos/modules/services/networking/bird-lg.nix
@@ -211,22 +211,22 @@ in
         };
         script = ''
           ${cfg.package}/bin/frontend \
-            --servers ${concatStringsSep "," cfg.frontend.servers } \
-            --domain ${cfg.frontend.domain} \
-            --listen ${cfg.frontend.listenAddress} \
-            --proxy-port ${toString cfg.frontend.proxyPort} \
-            --whois ${cfg.frontend.whois} \
-            --dns-interface ${cfg.frontend.dnsInterface} \
-            --bgpmap-info ${concatStringsSep "," cfg.frontend.bgpMapInfo } \
-            --title-brand ${cfg.frontend.titleBrand} \
-            --navbar-brand ${cfg.frontend.navbar.brand} \
-            --navbar-brand-url ${cfg.frontend.navbar.brandURL} \
-            --navbar-all-servers ${cfg.frontend.navbar.allServers} \
-            --navbar-all-url ${cfg.frontend.navbar.allServersURL} \
-            --net-specific-mode ${cfg.frontend.netSpecificMode} \
-            --protocol-filter ${concatStringsSep "," cfg.frontend.protocolFilter } \
-            --name-filter ${cfg.frontend.nameFilter} \
-            --time-out ${toString cfg.frontend.timeout} \
+            --servers="${concatStringsSep "," cfg.frontend.servers }" \
+            --domain="${cfg.frontend.domain}" \
+            --listen="${cfg.frontend.listenAddress}" \
+            --proxy-port="${toString cfg.frontend.proxyPort}" \
+            --whois="${cfg.frontend.whois}" \
+            --dns-interface="${cfg.frontend.dnsInterface}" \
+            --bgpmap-info="${concatStringsSep "," cfg.frontend.bgpMapInfo}" \
+            --title-brand="${cfg.frontend.titleBrand}" \
+            --navbar-brand="${cfg.frontend.navbar.brand}" \
+            --navbar-brand-url="${cfg.frontend.navbar.brandURL}" \
+            --navbar-all-servers="${cfg.frontend.navbar.allServers}" \
+            --navbar-all-url="${cfg.frontend.navbar.allServersURL}" \
+            --net-specific-mode="${cfg.frontend.netSpecificMode}" \
+            --protocol-filter="${concatStringsSep "," cfg.frontend.protocolFilter}" \
+            --name-filter="${cfg.frontend.nameFilter}" \
+            --time-out="${toString cfg.frontend.timeout}" \
             ${cfg.frontend.extraArgs}
         '';
       };
@@ -247,11 +247,11 @@ in
         };
         script = ''
           ${cfg.package}/bin/proxy \
-          --allowed ${concatStringsSep "," cfg.proxy.allowedIPs } \
-          --bird ${cfg.proxy.birdSocket} \
-          --listen ${cfg.proxy.listenAddress} \
-          --traceroute_bin ${cfg.proxy.traceroute.binary}
-          --traceroute_raw ${boolToString cfg.proxy.traceroute.rawOutput}
+          --allowed="${concatStringsSep "," cfg.proxy.allowedIPs}" \
+          --bird="${cfg.proxy.birdSocket}" \
+          --listen="${cfg.proxy.listenAddress}" \
+          --traceroute_bin="${cfg.proxy.traceroute.binary}" \
+          --traceroute_raw="${boolToString cfg.proxy.traceroute.rawOutput}" \
           ${cfg.proxy.extraArgs}
         '';
       };
