From: "mc-fugger" <mc-fugger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zabbix: Support for 5.4
Date: Thu, 11 Nov 2021 15:31:25 +0000
Message-ID: <145502.patch.f7a04c621241@nixpkgs.nixlore.dev>
In-Reply-To: <145502@nixpkgs.nixlore.dev>
References: <145502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145502/commits/f7a04c621241c6eb6ce4720f07d19b14ba82b5e4
X-GitHub-Login: mc-fugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/agent2.nix   | 5 ++++-
 pkgs/servers/monitoring/zabbix/versions.nix | 5 +++++
 pkgs/top-level/all-packages.nix             | 1 +
 pkgs/top-level/packages-config.nix          | 1 +
 4 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index 74b23c0bbd25..758c36a414ab 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -12,7 +12,10 @@ import ./versions.nix ({ version, sha256 }:
 
     modRoot = "src/go";
 
-    vendorSha256 = "1417qi061xc4m55z0vz420fr7qpi24kw5yj9wq7iic92smakgkjn";
+    vendorSha256 =
+        if "${lib.versions.majorMinor version}" == "5.0" then "1417qi061xc4m55z0vz420fr7qpi24kw5yj9wq7iic92smakgkjn"
+        else if "${lib.versions.majorMinor version}" == "5.4" then "17hx0lnxvc4vlsdp7h66x95rwwh5skk3kynphm605klfix4hjs2k"
+        else throw "unsupported version ${version} for zabbix-agent2";
 
     nativeBuildInputs = [ autoreconfHook pkg-config ];
     buildInputs = [ libiconv openssl pcre zlib ];
diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index cd9a62582729..ade5e70a5866 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,4 +1,9 @@
 generic: {
+  v54 = generic {
+    version = "5.4.7";
+    sha256 = "02bjdmx40nyc3kmm0c6w9ss1hmz62n5wq4ib9cc1vxp00vwaywml";
+  };
+
   v50 = generic {
     version = "5.0.17";
     sha256 = "11ppax0l0m8lzd1872g4l0jhng8bkkq3577kc364fmfxnsvkc60k";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 300f713caf0a..f213c1c0ff7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21581,6 +21581,7 @@ with pkgs;
     server = server-pgsql;
   };
 
+  zabbix54 = recurseIntoAttrs (zabbixFor "v54");
   zabbix50 = recurseIntoAttrs (zabbixFor "v50");
   zabbix40 = dontRecurseIntoAttrs (zabbixFor "v40");
 
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index d7dfbf5860bb..9aac5f166a07 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -28,6 +28,7 @@
       ut2004Packages
       zabbix40
       zabbix50
+      zabbix54
       zeroadPackages
     ;
 
