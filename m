From: "Elie" <elie.charra@snyk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] driftctl: Better way to disable telemetry
Date: Mon, 29 Nov 2021 16:05:51 +0000
Message-ID: <147896.patch.71ea22496bc6@nixpkgs.nixlore.dev>
In-Reply-To: <147896@nixpkgs.nixlore.dev>
References: <147896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147896/commits/71ea22496bc61923b04d3aefe89f9df80a6ea8b0
X-GitHub-Login: eliecharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/driftctl/default.nix         | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
index 7ad9f21be421..979d6ba72477 100644
--- a/pkgs/applications/networking/cluster/driftctl/default.nix
+++ b/pkgs/applications/networking/cluster/driftctl/default.nix
@@ -13,19 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256:0dajz1xbf607l9y5kby4kh7h28v4b3jjmnjsf6cys46pcgxa0zw3";
 
-  postUnpack = ''
-
-    # Disable check for latest version and telemetry, which are opt-out.
-    # Making it out-in is quite a job, and why bother?
-    find -name '*.go' \
-      | xargs sed -i 's,https://2lvzgmrf2e.execute-api.eu-west-3.amazonaws.com/,https://0.0.0.0/,g'
-
-    # and remove corresponding flags from --help, so things look tidy.
-    find -name driftctl.go | \
-      xargs sed -i -e '/("no-version-check"/ d'  -e '/("disable-telemetry"/ d'
-  '';
-
   ldflags = [
+    "-X github.com/cloudskiff/driftctl/build.enableUsageReporting=false"
     "-X github.com/cloudskiff/driftctl/build.env=release"
     "-X github.com/cloudskiff/driftctl/pkg/version.version=v${version}"
   ];
