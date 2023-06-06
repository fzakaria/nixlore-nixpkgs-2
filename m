From: "Martin" <stackshadow@evilbrain.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix missing getconf in gitlab.nix
Date: Tue, 06 Jun 2023 12:48:37 +0000
Message-ID: <236277.patch.3724b0e10962@nixpkgs.nixlore.dev>
In-Reply-To: <236277@nixpkgs.nixlore.dev>
References: <236277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236277/commits/3724b0e1096265338f6d4c8744aa754f4612b17b
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 9c18a2eed1c6..e175b41b0517 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -184,6 +184,7 @@ let
     coreutils
     procps
     findutils # Needed for gitlab:cleanup:orphan_job_artifact_files
+    getconf
   ];
 
   gitlab-rake = pkgs.stdenv.mkDerivation {
@@ -1463,6 +1464,8 @@ in {
         gzip
 
         procps # Sidekiq MemoryKiller
+
+        getconf # needed by prometheus exporter
       ];
       serviceConfig = {
         Type = "simple";
@@ -1643,6 +1646,7 @@ in {
         nodejs
         procps
         gnupg
+        getconf
       ];
       serviceConfig = {
         Type = "notify";
