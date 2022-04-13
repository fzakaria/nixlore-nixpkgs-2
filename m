From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginkgo: fix test falures
Date: Wed, 13 Apr 2022 14:17:56 +0000
Message-ID: <168493.patch.29a45a3bf986@nixpkgs.nixlore.dev>
In-Reply-To: <168493@nixpkgs.nixlore.dev>
References: <168493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168493/commits/29a45a3bf9860d3cb3bc0e26a23b65b58af10cc6
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in #161985 broke ginkgo's tests since it doesn't
respect excludedPackages in checks anymore

Should be resolved by #167912 once it hits master
---
 pkgs/development/tools/ginkgo/default.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ginkgo/default.nix b/pkgs/development/tools/ginkgo/default.nix
index 9985d43da2f7..1c5deeb86a36 100644
--- a/pkgs/development/tools/ginkgo/default.nix
+++ b/pkgs/development/tools/ginkgo/default.nix
@@ -12,9 +12,23 @@ buildGoModule rec {
   };
   vendorSha256 = "sha256-kMQ60HdsorZU27qoOY52DpwFwP+Br2bp8mRx+ZwnQlI=";
 
-  # integration tests expect more file changes
-  # types tests are missing CodeLocation
-  excludedPackages = [ "integration" "types" ];
+  excludedPackages = [
+    # integration tests expect more file changes
+    "integration"
+    # types tests are missing CodeLocation
+    "types"
+  ];
+
+  # make sure excludedPackages aren't tested
+  # remove once #167912 reaches master
+  checkPhase = ''
+    runHook preCheck
+    for pkg in $(getGoDirs ""); do
+      grep -q "$exclude" <<<$pkg && continue
+      buildGoDir test "$pkg"
+    done
+    runHook postCheck
+  '';
 
   meta = with lib; {
     homepage = "https://onsi.github.io/ginkgo/";
