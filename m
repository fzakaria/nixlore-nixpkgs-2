From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] collectd: add dependencies for plugins notify_email, openldap, openipmi, xencpu
Date: Mon, 16 Aug 2021 20:02:06 +0000
Message-ID: <134352.patch.b102c5f715ff@nixpkgs.nixlore.dev>
In-Reply-To: <134352@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352/commits/b102c5f715ff3e92552a3a26ef4840546b49a88e
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/collectd/plugins.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index dd578cd6393b..edda0e8fadfb 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -6,6 +6,7 @@
 , jdk
 , libatasmart
 , libdbi
+, libesmtp
 , libgcrypt
 , libmemcached, cyrus_sasl
 , libmodbus
@@ -19,12 +20,14 @@
 , libvirt
 , libxml2
 , libapparmor, libcap_ng, numactl
-, lvm2
 , lua
+, lvm2
 , lm_sensors
 , mongoc
 , mosquitto
 , net-snmp
+, openldap
+, openipmi
 , perl
 , postgresql
 , protobufc
@@ -35,6 +38,7 @@
 , rrdtool
 , udev
 , varnish
+, xen
 , yajl
 # Defaults to `null` for all supported plugins,
 # list of plugin names for a custom build
@@ -122,7 +126,9 @@ let
     intel_rdt = {};
     interface = {};
     ipc = {};
-    ipmi = {};
+    ipmi = {
+      buildInputs = [ openipmi ];
+    };
     iptables = {
       buildInputs = [
         libpcap
@@ -200,6 +206,12 @@ let
     openldap = {};
     openvpn = {};
     oracle = {};
+    notify_email = {
+      buildInputs = [ libesmtp ];
+    };
+    openldap = {
+      buildInputs = [ openldap ];
+    };
     ovs_events = {
       buildInputs = [ yajl ];
     };
@@ -318,6 +330,9 @@ let
     zfs_arc = {};
     zone = {};
     zookeeper = {};
+    xencpu = {
+      buildInputs = [ xen ];
+    };
   };
 
   configureFlags =
