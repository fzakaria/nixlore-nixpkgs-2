From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: remove scripts/go to fix go 1.15 build failure
Date: Sat, 26 Sep 2020 22:48:13 +0000
Message-ID: <98890.patch.904ee9be5113@nixpkgs.nixlore.dev>
In-Reply-To: <98890@nixpkgs.nixlore.dev>
References: <98890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98890/commits/904ee9be5113feaba56c42e9df77b6c49222143b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using subPackages to avoid building this directory would be more
idiomatic but then we would lose the majority of the go tests.
---
 pkgs/servers/monitoring/grafana/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix             | 4 +---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 975c09225101..ed9c579d9c38 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -25,6 +25,12 @@ buildGoModule rec {
       --replace 'var version = "5.0.0"'  'var version = "${version}"'
   '';
 
+  # fixes build failure with go 1.15:
+  # main module (github.com/grafana/grafana) does not contain package github.com/grafana/grafana/scripts/go
+  preBuild = ''
+    rm -rf scripts/go
+  '';
+
   postInstall = ''
     tar -xvf $srcStatic
     mkdir -p $out/share/grafana
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11b24dfc3f77..1b968ac765b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16509,9 +16509,7 @@ in
 
   gofish = callPackage ../servers/gopher/gofish { };
 
-  grafana = callPackage ../servers/monitoring/grafana {
-    buildGoModule = buildGo114Module;
-  };
+  grafana = callPackage ../servers/monitoring/grafana { };
 
   grafana-loki = callPackage ../servers/monitoring/loki {
     buildGoPackage = buildGo114Package;
