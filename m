From: "Sven Slootweg" <admin@cryto.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea: allow setuid/setgid syscalls
Date: Sun, 15 Nov 2020 15:31:32 +0000
Message-ID: <103910.patch.6bab91bbe8be@nixpkgs.nixlore.dev>
In-Reply-To: <103910@nixpkgs.nixlore.dev>
References: <103910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103910/commits/6bab91bbe8be558ddffc3b766bd65d9edf6c851f
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes `setuid` from the list of disallowed syscall categories for the Gitea service,
which is necessary for sendmail integration with opensmtpd (and possibly
other MTAs) to work. Without this fix, opensmtpd would coredump with a SIGSYS signal
when attempting to send a notification
e-mail from Gitea.
---
 nixos/modules/services/misc/gitea.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index af80e99746be..137fe77e5e98 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -542,7 +542,7 @@ in
         PrivateMounts = true;
         # System Call Filtering
         SystemCallArchitectures = "native";
-        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";
+        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @swap";
       };
 
       environment = {
