From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infracost: 0.9.3 -> 0.9.4
Date: Thu, 15 Jul 2021 11:55:47 +0000
Message-ID: <130266.patch.358457208c35@nixpkgs.nixlore.dev>
In-Reply-To: <130266@nixpkgs.nixlore.dev>
References: <130266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130266/commits/358457208c35abb322fd622dc225ac56f846f7d3
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/infracost/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/infracost/default.nix b/pkgs/tools/misc/infracost/default.nix
index c912eb3322bf..3d91dd6d9abb 100644
--- a/pkgs/tools/misc/infracost/default.nix
+++ b/pkgs/tools/misc/infracost/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "infracost";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "infracost";
     rev = "v${version}";
     repo = "infracost";
-    sha256 = "sha256-3AH/VUKIno/jObep5GNfIpyOW5TcfZ5UZyornJWTGOw=";
+    sha256 = "sha256-OQwMO9bhPK+Wjob8rAFYJQRpAYf1bPdRi2BjETjpSpE=";
   };
   vendorSha256 = "sha256-zMEtVPyzwW4SrbpydDFDqgHEC0/khkrSxlEnQ5I0he8=";
 
@@ -25,12 +25,7 @@ buildGoModule rec {
   '';
 
   postInstall = ''
-    # panic if .config directory can't be accessed
-    # https://github.com/infracost/infracost/pull/862
-    export HOME="$TMPDIR"
-    mkdir -p "$HOME/.config/infracost"
     export INFRACOST_SKIP_UPDATE_CHECK=true
-
     installShellCompletion --cmd infracost \
       --bash <($out/bin/infracost completion --shell bash) \
       --fish <($out/bin/infracost completion --shell fish) \
@@ -41,10 +36,7 @@ buildGoModule rec {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    export HOME="$TMPDIR"
-    mkdir -p "$HOME/.config/infracost"
     export INFRACOST_SKIP_UPDATE_CHECK=true
-
     $out/bin/infracost --help
     $out/bin/infracost --version | grep "v${version}"
 
@@ -60,7 +52,7 @@ buildGoModule rec {
       This helps developers, DevOps et al. quickly see the cost breakdown and
       compare different deployment options upfront.
     '';
-    license = [ licenses.asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ davegallant jk ];
   };
 }
