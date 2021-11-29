From: "Elie" <elie.charra@snyk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Moved from cloudskiff to snyk
Date: Mon, 29 Nov 2021 16:05:52 +0000
Message-ID: <147896.patch.a6e6e4545822@nixpkgs.nixlore.dev>
In-Reply-To: <147896@nixpkgs.nixlore.dev>
References: <147896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147896/commits/a6e6e454582264ce5d9c3859ebe77b4f7080fd17
X-GitHub-Login: eliecharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/driftctl/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
 mode change 100644 => 100755 pkgs/applications/networking/cluster/driftctl/default.nix

diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
old mode 100644
new mode 100755
index 979d6ba72477..fd7f76f3aa03
--- a/pkgs/applications/networking/cluster/driftctl/default.nix
+++ b/pkgs/applications/networking/cluster/driftctl/default.nix
@@ -5,7 +5,7 @@ buildGoModule rec {
   version = "0.18.0";
 
   src = fetchFromGitHub {
-    owner = "cloudskiff";
+    owner = "snyk";
     repo = "driftctl";
     rev = "v${version}";
     sha256 = "sha256:1k9mx3yh5qza5rikg38ls78gbi4mw8ar4c1x9ij863w1c28fdzlb";
@@ -14,14 +14,14 @@ buildGoModule rec {
   vendorSha256 = "sha256:0dajz1xbf607l9y5kby4kh7h28v4b3jjmnjsf6cys46pcgxa0zw3";
 
   ldflags = [
-    "-X github.com/cloudskiff/driftctl/build.enableUsageReporting=false"
-    "-X github.com/cloudskiff/driftctl/build.env=release"
-    "-X github.com/cloudskiff/driftctl/pkg/version.version=v${version}"
+    "-X github.com/snyk/driftctl/build.enableUsageReporting=false"
+    "-X github.com/snyk/driftctl/build.env=release"
+    "-X github.com/snyk/driftctl/pkg/version.version=v${version}"
   ];
 
   meta = with lib; {
     description = "Tool to track infrastructure drift";
-    homepage = "https://github.com/cloudskiff/driftctl";
+    homepage = "https://github.com/snyk/driftctl";
     license = licenses.asl20;
     maintainers = with maintainers; [ kaction ];
   };
