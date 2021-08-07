From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana-loki: update buildFlagsArray
Date: Sat, 07 Aug 2021 11:54:13 +0000
Message-ID: <133011.patch.f32bf28db2cc@nixpkgs.nixlore.dev>
In-Reply-To: <133011@nixpkgs.nixlore.dev>
References: <133011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133011/commits/f32bf28db2cc9b413ad235c96b7c9c27477f16b6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/monitoring/loki/default.nix | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index 5ce07f23faf6..d23a873ccecb 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -38,21 +38,15 @@ buildGoModule rec {
 
   passthru.tests = { inherit (nixosTests) loki; };
 
-  buildFlagsArray = let t = "github.com/grafana/loki/pkg/util/build"; in
-    [
-      "-ldflags=-s"
-      "-w"
-      "-X"
-      "${t}.Version=${version}"
-      "-X"
-      "${t}.BuildUser=nix@nixpkgs"
-      "-X"
-      "${t}.BuildDate=unknown"
-      "-X"
-      "${t}.Branch=unknown"
-      "-X"
-      "${t}.Revision=unknown"
-    ];
+  ldflags = let t = "github.com/grafana/loki/pkg/util/build"; in [
+    "-s"
+    "-w"
+    "-X ${t}.Version=${version}"
+    "-X ${t}.BuildUser=nix@nixpkgs"
+    "-X ${t}.BuildDate=unknown"
+    "-X ${t}.Branch=unknown"
+    "-X ${t}.Revision=unknown"
+  ];
 
   doCheck = true;
 
