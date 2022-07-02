From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: 1.2.117 -> 1.2.120
Date: Sat, 02 Jul 2022 12:52:53 +0000
Message-ID: <179901.patch.474863c8d2f0@nixpkgs.nixlore.dev>
In-Reply-To: <179901@nixpkgs.nixlore.dev>
References: <179901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179901/commits/474863c8d2f09bb6af9b178a41ad92d93b565797
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/werf/default.nix             | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/werf/default.nix b/pkgs/applications/networking/cluster/werf/default.nix
index d677b2d96dfd..d66d3380fcbe 100644
--- a/pkgs/applications/networking/cluster/werf/default.nix
+++ b/pkgs/applications/networking/cluster/werf/default.nix
@@ -5,20 +5,21 @@
 , installShellFiles
 , btrfs-progs
 , glibc
+, gitUpdater
 }:
 
 buildGoModule rec {
   pname = "werf";
-  version = "1.2.117";
+  version = "1.2.120";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "werf";
     rev = "v${version}";
-    sha256 = "sha256-bh+4Z4+BU1exOv113ScIw9VsGM+jRireyb9lArg/Zg4=";
+    sha256 = "sha256-Yy3nZGeEiolZawzvZCHM6vZje+eexbbsZN9lHJaDYwM=";
   };
 
-  vendorSha256 = "sha256-cW9sjMRLslEhgyI5Z7ypUtGgzCDASQ4m9yr6DoQKoz8=";
+  vendorSha256 = "sha256-OqDiq2+XysHhmw8oI1eyCL0358Ii0f0FyMLJ9JgyULc=";
 
   proxyVendor = true;
 
@@ -57,6 +58,12 @@ buildGoModule rec {
       --zsh <($out/bin/werf completion --shell=zsh)
   '';
 
+  passthru.updateScript = gitUpdater {
+    inherit pname version;
+    ignoredVersions = "1\.[3-9].*";
+    rev-prefix = "v";
+  };
+
   meta = with lib; {
     description = "GitOps delivery tool";
     longDescription = ''
