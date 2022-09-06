From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: disable static linking for Go packages
Date: Tue, 06 Sep 2022 18:33:26 +0000
Message-ID: <190034.patch.d03ee78667a4@nixpkgs.nixlore.dev>
In-Reply-To: <190034@nixpkgs.nixlore.dev>
References: <190034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190034/commits/d03ee78667a4b8807d11a0671d6b8ada87c956a8
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rancher/default.nix  | 2 --
 pkgs/applications/networking/cluster/tanka/default.nix    | 2 +-
 pkgs/development/embedded/arduino/arduino-cli/default.nix | 7 +++++--
 pkgs/development/tools/analysis/tfsec/default.nix         | 2 --
 pkgs/development/tools/datree/default.nix                 | 1 -
 pkgs/servers/misc/gobgpd/default.nix                      | 4 +---
 pkgs/servers/monitoring/mimir/default.nix                 | 1 -
 pkgs/servers/trickster/trickster.nix                      | 2 +-
 pkgs/tools/admin/scaleway-cli/default.nix                 | 2 --
 pkgs/tools/networking/gobgp/default.nix                   | 4 +---
 pkgs/tools/networking/ligolo-ng/default.nix               | 2 +-
 pkgs/tools/networking/vegeta/default.nix                  | 2 +-
 12 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rancher/default.nix b/pkgs/applications/networking/cluster/rancher/default.nix
index e89e35cf0f7d..f9581de7023b 100644
--- a/pkgs/applications/networking/cluster/rancher/default.nix
+++ b/pkgs/applications/networking/cluster/rancher/default.nix
@@ -15,8 +15,6 @@ buildGoModule rec {
     "-w"
     "-s"
     "-X main.VERSION=${version}"
-    "-extldflags"
-    "-static"
   ];
 
   vendorSha256 = "sha256-oclMnt6uJa8SG2fNM0fi+HCVMMi4rkykx8VpK/tXilQ=";
diff --git a/pkgs/applications/networking/cluster/tanka/default.nix b/pkgs/applications/networking/cluster/tanka/default.nix
index c9a5d7c60cee..4151890cfc9e 100644
--- a/pkgs/applications/networking/cluster/tanka/default.nix
+++ b/pkgs/applications/networking/cluster/tanka/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
 
   subPackages = [ "cmd/tk" ];
 
-  ldflags = [ "-s" "-w" "-extldflags '-static'" "-X github.com/grafana/tanka/pkg/tanka.CURRENT_VERSION=v${version}" ];
+  ldflags = [ "-s" "-w" "-X github.com/grafana/tanka/pkg/tanka.CURRENT_VERSION=v${version}" ];
 
   nativeBuildInputs = [ installShellFiles ];
 
diff --git a/pkgs/development/embedded/arduino/arduino-cli/default.nix b/pkgs/development/embedded/arduino/arduino-cli/default.nix
index 45f03f309a04..e4eb088b5d2d 100644
--- a/pkgs/development/embedded/arduino/arduino-cli/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-cli/default.nix
@@ -20,8 +20,11 @@ let
     doCheck = false;
 
     ldflags = [
-      "-s" "-w" "-X github.com/arduino/arduino-cli/version.versionString=${version}" "-X github.com/arduino/arduino-cli/version.commit=unknown"
-    ] ++ lib.optionals stdenv.isLinux [ "-extldflags '-static'" ];
+      "-s"
+      "-w"
+      "-X github.com/arduino/arduino-cli/version.versionString=${version}"
+      "-X github.com/arduino/arduino-cli/version.commit=unknown"
+    ];
 
     meta = with lib; {
       inherit (src.meta) homepage;
diff --git a/pkgs/development/tools/analysis/tfsec/default.nix b/pkgs/development/tools/analysis/tfsec/default.nix
index 03af3bf8e923..1a651c6443ec 100644
--- a/pkgs/development/tools/analysis/tfsec/default.nix
+++ b/pkgs/development/tools/analysis/tfsec/default.nix
@@ -18,8 +18,6 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X github.com/aquasecurity/tfsec/version.Version=${version}"
-    ## not sure if this is needed (https://github.com/aquasecurity/tfsec/blob/master/.goreleaser.yml#L6)
-    # "-extldflags '-fno-PIC -static'"
   ];
 
   vendorSha256 = "sha256-QwMoieziiQsD22qrjHJA+Yjar+wrwx1/37PaS3ghUiU=";
diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
index 921872e41288..b10d8d779d9c 100644
--- a/pkgs/development/tools/datree/default.nix
+++ b/pkgs/development/tools/datree/default.nix
@@ -14,7 +14,6 @@ buildGoModule rec {
   vendorSha256 = "sha256-FvLNG7zz/tPW8SdUvfD1e4/a7nBHFOvhpyn2cXZE9AA=";
 
   ldflags = [
-    "-extldflags '-static'"
     "-s"
     "-w"
     "-X github.com/datreeio/datree/cmd.CliVersion=${version}"
diff --git a/pkgs/servers/misc/gobgpd/default.nix b/pkgs/servers/misc/gobgpd/default.nix
index 3d475b81a608..83633060d437 100644
--- a/pkgs/servers/misc/gobgpd/default.nix
+++ b/pkgs/servers/misc/gobgpd/default.nix
@@ -17,9 +17,7 @@ buildGoModule rec {
     export CGO_ENABLED=0
   '';
 
-  ldflags = [
-    "-s" "-w" "-extldflags '-static'"
-  ];
+  ldflags = [ "-s" "-w" ];
 
   subPackages = [ "cmd/gobgpd" ];
 
diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
index 57f99a4388c8..85da5f3240e5 100644
--- a/pkgs/servers/monitoring/mimir/default.nix
+++ b/pkgs/servers/monitoring/mimir/default.nix
@@ -23,7 +23,6 @@ buildGoModule rec {
 
   ldflags = let t = "github.com/grafana/mimir/pkg/util/version";
   in [
-    ''-extldflags "-static"''
     "-s"
     "-w"
     "-X ${t}.Version=${version}"
diff --git a/pkgs/servers/trickster/trickster.nix b/pkgs/servers/trickster/trickster.nix
index a798e0ceff0d..25070b3b2ef8 100644
--- a/pkgs/servers/trickster/trickster.nix
+++ b/pkgs/servers/trickster/trickster.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     let
       ldflags = with lib;
         concatStringsSep " " (
-          [ "-extldflags '-static'" "-s" "-w" ] ++
+          [ "-s" "-w" ] ++
           (mapAttrsToList (n: v: "-X main.application${n}=${v}") {
             BuildTime = "1970-01-01T00:00:00+0000";
             GitCommitID = rev;
diff --git a/pkgs/tools/admin/scaleway-cli/default.nix b/pkgs/tools/admin/scaleway-cli/default.nix
index d420528fe788..9d88e4725b98 100644
--- a/pkgs/tools/admin/scaleway-cli/default.nix
+++ b/pkgs/tools/admin/scaleway-cli/default.nix
@@ -15,8 +15,6 @@ buildGoModule rec {
 
   ldflags = [
     "-w"
-    "-extldflags"
-    "-static"
     "-X main.Version=${version}"
     "-X main.GitCommit=ref/tags/${version}"
     "-X main.GitBranch=HEAD"
diff --git a/pkgs/tools/networking/gobgp/default.nix b/pkgs/tools/networking/gobgp/default.nix
index 3ec466e92663..2124d9cf173f 100644
--- a/pkgs/tools/networking/gobgp/default.nix
+++ b/pkgs/tools/networking/gobgp/default.nix
@@ -17,9 +17,7 @@ buildGoModule rec {
     export CGO_ENABLED=0
   '';
 
-  ldflags = [
-    "-s" "-w" "-extldflags '-static'"
-  ];
+  ldflags = [ "-s" "-w" ];
 
   subPackages = [ "cmd/gobgp" ];
 
diff --git a/pkgs/tools/networking/ligolo-ng/default.nix b/pkgs/tools/networking/ligolo-ng/default.nix
index 1618dac132ee..4d206c90c575 100644
--- a/pkgs/tools/networking/ligolo-ng/default.nix
+++ b/pkgs/tools/networking/ligolo-ng/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
     export CGO_ENABLED=0
   '';
 
-  ldflags = [ "-s" "-w" "-extldflags '-static'" ];
+  ldflags = [ "-s" "-w" ];
 
   vendorSha256 = "sha256-dzHdPgOjYXSozDxehkVNQocsYdH0u0p80c1THUzedk8=";
 
diff --git a/pkgs/tools/networking/vegeta/default.nix b/pkgs/tools/networking/vegeta/default.nix
index 6e7bbaa8366b..e79807a17774 100644
--- a/pkgs/tools/networking/vegeta/default.nix
+++ b/pkgs/tools/networking/vegeta/default.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     Version = version;
     Commit = rev;
     Date = "1970-01-01T00:00:00Z";
-  }) ++ [ "-s" "-w" "-extldflags '-static'" ];
+  }) ++ [ "-s" "-w" ];
 
   meta = with lib; {
     description = "Versatile HTTP load testing tool";
