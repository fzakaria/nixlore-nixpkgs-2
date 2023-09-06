From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/gitlab: use git 2.41 for gitlab 16.3
Date: Wed, 06 Sep 2023 13:37:18 +0000
Message-ID: <253629.patch.23dc596670b8@nixpkgs.nixlore.dev>
In-Reply-To: <253629@nixpkgs.nixlore.dev>
References: <253629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253629/commits/23dc596670b89405310f9165561e6444092336be
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 30 +++++++++++++++++++-------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 689726fcae28..d5aaa4fe3b03 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -14,6 +14,20 @@ let
                       else
                         pkgs.postgresql_13;
 
+  # gitlab 16.3.0 requires git 2.41.0, but nixos 23.05 is at 2.40.1
+  gitPackage = if
+    versionOlder pkgs.git.version "2.41.0" && lib.versionAtLeast (lib.getVersion cfg.packages.gitlab) "16.3"
+  then
+    pkgs.git.overrideAttrs (old: rec {
+      version = "2.41.0";
+      src = pkgs.fetchurl {
+        url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
+        hash = "sha256-50i6/UJM/oCyEsvG8bvMw6R9SGL7HreYiHd1BHhWgEA=";
+      };
+    })
+  else
+    pkgs.git;
+
   gitlabSocket = "${cfg.statePath}/tmp/sockets/gitlab.socket";
   gitalySocket = "${cfg.statePath}/tmp/sockets/gitaly.socket";
   pathUrlQuote = url: replaceStrings ["/"] ["%2F"] url;
@@ -43,7 +57,7 @@ let
     prometheus_listen_addr = "localhost:9236"
 
     [git]
-    bin_path = "${pkgs.git}/bin/git"
+    bin_path = "${gitPackage}/bin/git"
 
     [gitlab-shell]
     dir = "${cfg.packages.gitlab-shell}"
@@ -179,7 +193,7 @@ let
   runtimeDeps = with pkgs; [
     nodejs
     gzip
-    git
+    gitPackage
     gnutar
     postgresqlPackage
     coreutils
@@ -1130,7 +1144,7 @@ in {
       }
     ];
 
-    environment.systemPackages = [ pkgs.git gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];
+    environment.systemPackages = [ gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];
 
     systemd.targets.gitlab = {
       description = "Common target for all GitLab services.";
@@ -1304,7 +1318,7 @@ in {
         jq
         openssl
         replace-secret
-        git
+        gitPackage
       ];
       serviceConfig = {
         Type = "oneshot";
@@ -1459,7 +1473,7 @@ in {
       });
       path = with pkgs; [
         postgresqlPackage
-        git
+        gitPackage
         ruby
         openssh
         nodejs
@@ -1489,7 +1503,7 @@ in {
       partOf = [ "gitlab.target" ];
       path = with pkgs; [
         openssh
-        git
+        gitPackage
         gzip
         bzip2
       ];
@@ -1572,7 +1586,7 @@ in {
       path = with pkgs; [
         remarshal
         exiftool
-        git
+        gitPackage
         gnutar
         gzip
         openssh
@@ -1645,7 +1659,7 @@ in {
       environment = gitlabEnv;
       path = with pkgs; [
         postgresqlPackage
-        git
+        gitPackage
         openssh
         nodejs
         procps
