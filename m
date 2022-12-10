From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-xmpp-alerts: 0.5.3 -> 0.5.6
Date: Sat, 10 Dec 2022 21:54:37 +0000
Message-ID: <205559.patch.d9f5e1853380@nixpkgs.nixlore.dev>
In-Reply-To: <205559@nixpkgs.nixlore.dev>
References: <205559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205559/commits/d9f5e18533809c24846199604faa3feafb43bccd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/xmpp-alerts.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
index f34d22a5faa8..af5f631a8d78 100644
--- a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
+++ b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
@@ -6,19 +6,27 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "prometheus-xmpp-alerts";
-  version = "0.5.3";
+  version = "0.5.6";
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-gb7lFRqqw4w/B+Sw0iteDkuGsPfw/ZZ+sRMTu5vxIUo=";
+    sha256 = "sha256-PwShGS1rbfZCK5OS6Cnn+mduOpWAD4fC69mcGB5GB1c=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "bs4" "beautifulsoup4"
+  '';
+
   propagatedBuildInputs = [
     prometheus-alertmanager
   ] ++ (with python3Packages; [
     aiohttp
+    aiohttp-openmetrics
+    beautifulsoup4
+    jinja2
     slixmpp
     prometheus-client
     pyyaml
@@ -29,6 +37,8 @@ python3Packages.buildPythonApplication rec {
     pytz
   ];
 
+  pythonImportsCheck = [ "prometheus_xmpp" ];
+
   meta = {
     description = "XMPP Web hook for Prometheus";
     homepage = "https://github.com/jelmer/prometheus-xmpp-alerts";
