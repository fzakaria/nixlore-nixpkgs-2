From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafanaPlugin: add platform only when multiple zipHash are specified
Date: Tue, 13 Jun 2023 08:34:20 +0000
Message-ID: <237513.patch.3aeed401b910@nixpkgs.nixlore.dev>
In-Reply-To: <237513@nixpkgs.nixlore.dev>
References: <237513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237513/commits/3aeed401b91035a5403ac67c1c2dd0738db0ea83
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-plugin.nix        | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
index 25a381e2a8fa..7894e759b168 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
@@ -4,17 +4,24 @@
 let plat = stdenvNoCC.targetPlatform.system; in stdenvNoCC.mkDerivation ({
   inherit pname version;
 
-  src = (fetchurl {
-    name = "${pname}-${version}-${plat}.zip";
-    hash = if lib.isAttrs zipHash then zipHash.${plat} or (throw "unsupported system") else zipHash;
-    url = "https://grafana.com/api/plugins/${pname}/versions/${version}/download" +
-    {
-      x86_64-linux = "?os=linux&arch=amd64";
-      aarch64-linux = "?os=linux&arch=arm64";
-      x86_64-darwin = "?os=darwin&arch=amd64";
-      aarch64-darwin = "?os=darwin&arch=arm64";
-     }.${plat} or (throw "unknown system");
-  });
+  src = if lib.isAttrs zipHash then
+    fetchurl {
+      name = "${pname}-${version}-${plat}.zip";
+      hash = zipHash.${plat} or (throw "unsupported system");
+      url = "https://grafana.com/api/plugins/${pname}/versions/${version}/download" + {
+        x86_64-linux = "?os=linux&arch=amd64";
+        aarch64-linux = "?os=linux&arch=arm64";
+        x86_64-darwin = "?os=darwin&arch=amd64";
+        aarch64-darwin = "?os=darwin&arch=arm64";
+      }.${plat} or (throw "unknown system");
+    }
+  else
+    fetchurl {
+      name = "${pname}-${version}.zip";
+      hash = zipHash;
+      url = "https://grafana.com/api/plugins/${pname}/versions/${version}/download";
+    }
+  ;
 
   nativeBuildInputs = [ unzip ];
 
