From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duosec: Split `mkdir` mode into `chmod` command for clarity
Date: Thu, 08 Jun 2023 22:27:20 +0000
Message-ID: <236751.patch.dbfc57f842cb@nixpkgs.nixlore.dev>
In-Reply-To: <236751@nixpkgs.nixlore.dev>
References: <236751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236751/commits/dbfc57f842cbc19226467e05e9e9bd612c31daba
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by ShellCheck
<https://github.com/koalaman/shellcheck/wiki/SC2174>.
---
 nixos/modules/security/duosec.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
index 02b11766b3c0..23211be803b6 100644
--- a/nixos/modules/security/duosec.nix
+++ b/nixos/modules/security/duosec.nix
@@ -196,7 +196,8 @@ in
     system.activationScripts = {
       login_duo = mkIf cfg.ssh.enable ''
         if test -f "${cfg.secretKeyFile}"; then
-          mkdir -m 0755 -p /etc/duo
+          mkdir -p /etc/duo
+          chmod 0755 /etc/duo
 
           umask 0077
           conf="$(mktemp)"
@@ -211,7 +212,8 @@ in
       '';
       pam_duo = mkIf cfg.pam.enable ''
         if test -f "${cfg.secretKeyFile}"; then
-          mkdir -m 0755 -p /etc/duo
+          mkdir -p /etc/duo
+          chmod 0755 /etc/duo
 
           umask 0077
           conf="$(mktemp)"
