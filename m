From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] nixos: systemd: remove unhelpful comments in additionalUpstreamSystemUnits
Date: Sun, 13 Mar 2022 16:07:44 +0000
Message-ID: <164016.patch.92af44e04df3@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016/commits/92af44e04df36947d844b1f49bf14443d378e9db
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janne Heß <janne@hess.ooo>
---
 nixos/modules/system/boot/systemd/coredump.nix | 1 -
 nixos/modules/system/boot/systemd/journald.nix | 1 -
 nixos/modules/system/boot/systemd/logind.nix   | 1 -
 nixos/modules/system/boot/systemd/tmpfiles.nix | 1 -
 4 files changed, 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index a437da68c97c..b6ee2cff1f9a 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -30,7 +30,6 @@ in {
 
   config = {
     systemd.additionalUpstreamSystemUnits = [
-      # Coredumps.
       "systemd-coredump.socket"
       "systemd-coredump@.service"
     ];
diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 41a711855ca1..7e14c8ae4077 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -82,7 +82,6 @@ in {
 
   config = {
     systemd.additionalUpstreamSystemUnits = [
-      # Journal.
       "systemd-journald.socket"
       "systemd-journald@.socket"
       "systemd-journald-varlink@.socket"
diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
index c02813760b57..c1e6cfe61d04 100644
--- a/nixos/modules/system/boot/systemd/logind.nix
+++ b/nixos/modules/system/boot/systemd/logind.nix
@@ -78,7 +78,6 @@ in
 
   config = {
     systemd.additionalUpstreamSystemUnits = [
-      # Login stuff.
       "systemd-logind.service"
       "autovt@.service"
       "systemd-user-sessions.service"
diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 874246cb9c4b..57d44c8591ed 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -42,7 +42,6 @@ in
 
   config = {
     systemd.additionalUpstreamSystemUnits = [
-      # Temporary file creation / cleanup.
       "systemd-tmpfiles-clean.service"
       "systemd-tmpfiles-clean.timer"
       "systemd-tmpfiles-setup.service"
