From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appdaemon: relax dependencies
Date: Sun, 13 Dec 2020 10:27:32 +0000
Message-ID: <106811.patch.b7bb2234dfb3@nixpkgs.nixlore.dev>
In-Reply-To: <106811@nixpkgs.nixlore.dev>
References: <106811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106811/commits/b7bb2234dfb374245531010dd371d4cdb29768f2
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/appdaemon.nix     | 24 +---------
 .../home-assistant/relax_versions.patch       | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/relax_versions.patch

diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
index 4614e1d64cad..b4707c382961 100644
--- a/pkgs/servers/home-assistant/appdaemon.nix
+++ b/pkgs/servers/home-assistant/appdaemon.nix
@@ -42,29 +42,7 @@ in python.pkgs.buildPythonApplication rec {
   # no tests implemented
   doCheck = false;
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "pyyaml==5.3" "pyyaml" \
-      --replace "pid==2.2.5" "pid" \
-      --replace "Jinja2==2.11.1" "Jinja2" \
-      --replace "pytz==2019.3" "pytz" \
-      --replace "aiohttp==3.6.2" "aiohttp>=3.6" \
-      --replace "iso8601==0.1.12" "iso8601>=0.1" \
-      --replace "azure==4.0.0" "azure-mgmt-compute
-    azure-mgmt-storage
-    azure-mgmt-resource
-    azure-keyvault-secrets
-    azure-storage-blob" \
-      --replace "sockjs==0.10.0" "sockjs" \
-      --replace "deepdiff==4.3.1" "deepdiff" \
-      --replace "voluptuous==0.11.7" "voluptuous" \
-      --replace "astral==1.10.1" "astral" \
-      --replace "python-socketio==4.4.0" "python-socketio" \
-      --replace "feedparser==5.2.1" "feedparser>=5.2.1" \
-      --replace "aiohttp_jinja2==1.2.0" "aiohttp_jinja2>=1.2.0" \
-      --replace "pygments==2.6.1" "pygments>=2.6.1" \
-      --replace "paho-mqtt==1.5.0" "paho-mqtt>=1.5.0"
-  '';
+  patches = [ ./relax_versions.patch ];
 
   meta = with lib; {
     description = "Sandboxed Python execution environment for writing automation apps for Home Assistant";
diff --git a/pkgs/servers/home-assistant/relax_versions.patch b/pkgs/servers/home-assistant/relax_versions.patch
new file mode 100644
index 000000000000..0e62b81f0640
--- /dev/null
+++ b/pkgs/servers/home-assistant/relax_versions.patch
@@ -0,0 +1,46 @@
+diff --git a/requirements.txt b/requirements.txt
+index 61f708b1..d2006af9 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -1,21 +1,25 @@
+-astral==1.10.1
+-pytz==2019.3
++astral
++pytz
+ requests>=2.22.0
+ websocket-client==0.57.0
+-aiohttp==3.6.2
++aiohttp
+ yarl==1.4.2
+-Jinja2==2.11.1
+-aiohttp_jinja2==1.2.0
+-pyyaml==5.3
+-voluptuous==0.11.7
+-feedparser==5.2.1
+-iso8601==0.1.12
++Jinja2
++aiohttp_jinja2
++pyyaml
++voluptuous
++feedparser
++iso8601
+ bcrypt==3.1.7
+-paho-mqtt==1.5.0
++paho-mqtt
+-python-socketio==4.4.0
+-deepdiff==4.3.1
++python-socketio
++deepdiff
+ python-dateutil==2.8.1
+-pid==2.2.5
+-azure==4.0.0
+-pygments==2.6.1
+-sockjs==0.10.0
++pid
++azure-mgmt-compute
++azure-mgmt-storage
++azure-mgmt-resource
++azure-keyvault-secrets
++azure-storage-blob
++pygments
++sockjs
