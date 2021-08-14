From: "Jan Pelle Thomson" <dev@skeleten.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/gocd-agent, nixos/gocd-server: Make use of `literalExample`
Date: Sat, 14 Aug 2021 07:51:53 +0000
Message-ID: <133901.patch.91025323b6c2@nixpkgs.nixlore.dev>
In-Reply-To: <133901@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901/commits/91025323b6c2f58efc4d52354b6c9f41c3b4096d
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/gocd-agent/default.nix      | 2 +-
 .../services/continuous-integration/gocd-server/default.nix     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
index d384115a703a..50c6e39735e2 100644
--- a/nixos/modules/services/continuous-integration/gocd-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
@@ -46,7 +46,7 @@ in {
 
       packages = mkOption {
         default = [ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ];
-        defaultText = "[ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ]";
+        defaultText = literalExample "[ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ]";
         type = types.listOf types.package;
         description = ''
           Packages to add to PATH for the Go.CD agent process.
diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
index 04921fdf01b5..8c21eab350ed 100644
--- a/nixos/modules/services/continuous-integration/gocd-server/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-server/default.nix
@@ -78,7 +78,7 @@ in {
 
       packages = mkOption {
         default = [ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ];
-        defaultText = "[ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ]";
+        defaultText = literalExample "[ pkgs.stdenv pkgs.git config.programs.ssh.package pkgs.nix ]";
         type = types.listOf types.package;
         description = ''
           Packages to add to PATH for the Go.CD server's process.
