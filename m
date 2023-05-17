From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] grafanaPlugins.netsage-sankey-panel: init at 1.1.0
Date: Wed, 17 May 2023 20:04:49 +0000
Message-ID: <232490.patch.31fe2d41d586@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490/commits/31fe2d41d586b1052761e054925b0bbab8cf140c
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netsage-sankey-panel/default.nix      | 15 +++++++++++++++
 .../monitoring/grafana/plugins/plugins.nix        |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
new file mode 100644
index 000000000000..d97e529c2037
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
@@ -0,0 +1,15 @@
+{ lib, grafanaPlugin }:
+
+grafanaPlugin rec {
+  pname = "netsage-sankey-panel";
+  version = "1.1.1";
+  zipHash = "sha256-WmXcIsV6jP2Z53qbqsEAElQI+VzoJFaVU8ib91+ZYM8=";
+  meta = with lib; {
+    homepage = "https://github.com/netsage-project/netsage-sankey-panel/";
+    changelog = "https://github.com/netsage-project/netsage-sankey-panel/releases/tag/v${version}";
+    description = "Panel plugin for generating Sankey diagrams in Grafana 7.0+";
+    license = licenses.asl20;
+    maintainers = teams.wdz.members;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 8bbd738f7ab9..49cdfe646c15 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -14,4 +14,5 @@
   redis-app = callPackage ./redis-app { };
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
+  netsage-sankey-panel = callPackage ./netsage-sankey-panel { };
 }
