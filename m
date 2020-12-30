From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] grafanaPlugins.grafana-clock-panel: init at 1.1.1
Date: Wed, 30 Dec 2020 18:02:51 +0000
Message-ID: <107980.patch.007ae5697320@nixpkgs.nixlore.dev>
In-Reply-To: <107980@nixpkgs.nixlore.dev>
References: <107980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107980/commits/007ae569732019d0fc9cdbb4eea40c8410968369
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-clock-panel/default.nix | 13 +++++++++++++
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix
new file mode 100644
index 000000000000..c0648c97e68b
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clock-panel/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin rec {
+  pname = "grafana-clock-panel";
+  version = "1.1.1";
+  zipHash = "sha256-SvZyg7r+XG6i7jqYwxpPn6ZzJc7qmtfPtyphYppURDk=";
+  meta = with lib; {
+    description = "Clock panel for Grafana";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lukegb ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 9b45ab9c58fd..d1b881f19dad 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -3,4 +3,6 @@
   inherit callPackage;
 
   grafanaPlugin = callPackage ./grafana-plugin.nix { };
+
+  grafana-clock-panel = callPackage ./grafana-clock-panel { };
 }
