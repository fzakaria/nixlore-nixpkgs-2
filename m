From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: use patched git version from gitaly
Date: Wed, 25 May 2022 03:45:56 +0000
Message-ID: <174393.patch.d24896a69d66@nixpkgs.nixlore.dev>
In-Reply-To: <174393@nixpkgs.nixlore.dev>
References: <174393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174393/commits/d24896a69d6606d7112002dfa06f4eefa8511c1a
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix        | 14 ++++----
 .../gitlab/gitaly/default.nix                 | 35 ++++++++++++++++---
 2 files changed, 38 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 0811b34156e4..dcc1f23487f7 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -13,6 +13,8 @@ let
                       else
                         pkgs.postgresql_12;
 
+  gitPackage = cfg.packages.gitaly.git;
+
   gitlabSocket = "${cfg.statePath}/tmp/sockets/gitlab.socket";
   gitalySocket = "${cfg.statePath}/tmp/sockets/gitaly.socket";
   pathUrlQuote = url: replaceStrings ["/"] ["%2F"] url;
@@ -37,7 +39,7 @@ let
     prometheus_listen_addr = "localhost:9236"
 
     [git]
-    bin_path = "${pkgs.git}/bin/git"
+    bin_path = "${gitPackage}/bin/git"
 
     [gitaly-ruby]
     dir = "${cfg.packages.gitaly.ruby}"
@@ -133,7 +135,7 @@ let
       };
       workhorse.secret_file = "${cfg.statePath}/.gitlab_workhorse_secret";
       gitlab_kas.secret_file = "${cfg.statePath}/.gitlab_kas_secret";
-      git.bin_path = "git";
+      git.bin_path = "${gitPackage}/bin/git";
       monitoring = {
         ip_whitelist = [ "127.0.0.0/8" "::1/128" ];
         sidekiq_exporter = {
@@ -1271,7 +1273,7 @@ in {
       });
       path = with pkgs; [
         postgresqlPackage
-        git
+        gitPackage
         ruby
         openssh
         nodejs
@@ -1302,7 +1304,7 @@ in {
       path = with pkgs; [
         openssh
         procps  # See https://gitlab.com/gitlab-org/gitaly/issues/1562
-        git
+        gitPackage
         cfg.packages.gitaly.rubyEnv
         cfg.packages.gitaly.rubyEnv.wrappedRuby
         gzip
@@ -1347,7 +1349,7 @@ in {
       partOf = [ "gitlab.target" ];
       path = with pkgs; [
         exiftool
-        git
+        gitPackage
         gnutar
         gzip
         openssh
@@ -1408,7 +1410,7 @@ in {
       environment = gitlabEnv;
       path = with pkgs; [
         postgresqlPackage
-        git
+        gitPackage
         openssh
         nodejs
         procps
diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index 127a4ec461fc..2790dea9245c 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/default.nix
@@ -1,7 +1,19 @@
-{ lib, fetchFromGitLab, fetchFromGitHub, buildGoModule, ruby
-, bundlerEnv, pkg-config
-# libgit2 + dependencies
-, libgit2_1_3_0, openssl, zlib, pcre, http-parser }:
+{ lib
+, fetchFromGitLab
+, fetchFromGitHub
+, fetchurl
+, buildGoModule
+, ruby
+, bundlerEnv
+, pkg-config
+, git
+  # libgit2 + dependencies
+, libgit2_1_3_0
+, openssl
+, zlib
+, pcre
+, http-parser
+}:
 
 let
   rubyEnv = bundlerEnv rec {
@@ -15,7 +27,7 @@ let
   gitaly_package = "gitlab.com/gitlab-org/gitaly/v${lib.versions.major version}";
 in
 
-buildGoModule {
+buildGoModule rec {
   pname = "gitaly";
   inherit version;
 
@@ -30,6 +42,19 @@ buildGoModule {
 
   passthru = {
     inherit rubyEnv;
+    git =
+      let
+        ver = "2.35.1";
+        patchDir = "${src}/_support/git-patches/v${ver}.gl1/";
+      in
+      git.overrideAttrs (oldAttrs: rec {
+        version = ver;
+        src = fetchurl {
+          url = "https://www.kernel.org/pub/software/scm/git/git-${ver}.tar.xz";
+          sha256 = "sha256-12hSjmRD9logMDYmbxylD50Se6iXUeMurTcRftkZEIA=";
+        };
+        patches = oldAttrs.patches ++ map (p: patchDir + p) (builtins.attrNames (builtins.readDir patchDir));
+      });
   };
 
   ldflags = "-X ${gitaly_package}/internal/version.version=${version} -X ${gitaly_package}/internal/version.moduleVersion=${version}";
