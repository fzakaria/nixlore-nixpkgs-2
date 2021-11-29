From: "Elie" <elie.charra@snyk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] driftctl: Remove useless test workarounds
Date: Mon, 29 Nov 2021 16:05:49 +0000
Message-ID: <147896.patch.ef8dc33c03d2@nixpkgs.nixlore.dev>
In-Reply-To: <147896@nixpkgs.nixlore.dev>
References: <147896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147896/commits/ef8dc33c03d2092f7675e17aed29f039dd64094a
X-GitHub-Login: eliecharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/driftctl/default.nix     | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
index 44b408011773..db96fd0ea9b7 100644
--- a/pkgs/applications/networking/cluster/driftctl/default.nix
+++ b/pkgs/applications/networking/cluster/driftctl/default.nix
@@ -14,19 +14,6 @@ buildGoModule rec {
   vendorSha256 = "sha256:0dajz1xbf607l9y5kby4kh7h28v4b3jjmnjsf6cys46pcgxa0zw3";
 
   postUnpack = ''
-    # Without this, tests fail to locate aws/3.19.0.json
-    for prefix in /                        \
-                  /pkg                     \
-                  /pkg/analyser            \
-                  /pkg/alerter             \
-                  /pkg/remote              \
-                  /pkg/middlewares         \
-                  /pkg/cmd/scan/output     \
-                  /pkg/iac/terraform/state \
-                  /pkg/iac/supplier ; do
-      mkdir -p ./source/$prefix/github.com/cloudskiff
-      ln -sf $PWD/source ./source/$prefix/github.com/cloudskiff/driftctl
-    done
 
     # Disable check for latest version and telemetry, which are opt-out.
     # Making it out-in is quite a job, and why bother?
@@ -41,10 +28,6 @@ buildGoModule rec {
     # that would work, we here we go old-school.
     find -name version.go | xargs sed -i -e 's/"dev"/"${version}"/'
     find -name build.go | xargs sed -i -e 's/"dev"/"release"/'
-
-    # Fix the tests that checks for dev-dev.
-    find -name version_test.go | xargs sed -i -e 's/"dev-dev/"${version}/'
-    find -name driftctl_test.go | xargs sed -i -e 's/"dev-dev/"${version}/'
   '';
 
   meta = with lib; {
