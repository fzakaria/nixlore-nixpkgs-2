From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auditbeat{,6,7}: add
Date: Mon, 13 Sep 2021 16:13:43 +0000
Message-ID: <137661.patch.ce54e4d59de5@nixpkgs.nixlore.dev>
In-Reply-To: <137661@nixpkgs.nixlore.dev>
References: <137661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137661/commits/ce54e4d59de5af3f9b3cebe674d9900ed93fb99d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/beats/6.x.nix | 1 +
 pkgs/misc/logging/beats/7.x.nix | 5 +++--
 pkgs/top-level/all-packages.nix | 3 +++
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/logging/beats/6.x.nix b/pkgs/misc/logging/beats/6.x.nix
index 81b8ba0ab5bf..23f12b6ad22d 100644
--- a/pkgs/misc/logging/beats/6.x.nix
+++ b/pkgs/misc/logging/beats/6.x.nix
@@ -23,6 +23,7 @@ let beat = package : extraArgs : buildGoPackage (rec {
       };
     } // extraArgs);
 in rec {
+  auditbeat6  = beat "auditbeat"  {meta.description = "Lightweight shipper for audit data";};
   filebeat6   = beat "filebeat"   {meta.description = "Lightweight shipper for logfiles";};
   heartbeat6  = beat "heartbeat"  {meta.description = "Lightweight shipper for uptime monitoring";};
   metricbeat6 = beat "metricbeat" {
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index 99a79fecedc5..b6e9530b6608 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -24,8 +24,9 @@ let beat = package: extraArgs: buildGoModule (rec {
 } // extraArgs);
 in
 rec {
-  filebeat7 = beat "filebeat" { meta.description = "Lightweight shipper for logfiles"; };
-  heartbeat7 = beat "heartbeat" { meta.description = "Lightweight shipper for uptime monitoring"; };
+  auditbeat7  = beat "auditbeat"  { meta.description = "Lightweight shipper for audit data"; };
+  filebeat7   = beat "filebeat"   { meta.description = "Lightweight shipper for logfiles"; };
+  heartbeat7  = beat "heartbeat"  { meta.description = "Lightweight shipper for uptime monitoring"; };
   metricbeat7 = beat "metricbeat" {
     meta.description = "Lightweight shipper for metrics";
     passthru.tests =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89756d2669c1..bdfe36f2e205 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1960,6 +1960,7 @@ with pkgs;
   bchunk = callPackage ../tools/cd-dvd/bchunk { };
 
   inherit (callPackages ../misc/logging/beats/6.x.nix { })
+    auditbeat6
     filebeat6
     heartbeat6
     metricbeat6
@@ -1967,12 +1968,14 @@ with pkgs;
     journalbeat6;
 
   inherit (callPackages ../misc/logging/beats/7.x.nix { })
+    auditbeat7
     filebeat7
     heartbeat7
     metricbeat7
     packetbeat7
     journalbeat7;
 
+  auditbeat = auditbeat6;
   filebeat = filebeat6;
   heartbeat = heartbeat6;
   metricbeat = metricbeat6;
