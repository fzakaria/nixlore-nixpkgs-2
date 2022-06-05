From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] openldap: Allow notify outside of main thread
Date: Sun, 05 Jun 2022 19:13:45 +0000
Message-ID: <176449.patch.510650a40b6f@nixpkgs.nixlore.dev>
In-Reply-To: <176449@nixpkgs.nixlore.dev>
References: <176449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176449/commits/510650a40b6fbc66ee98fa4a6ace398745da697a
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug I observed in deployment on a RPi, but not able to
reproduce in tests.
---
 nixos/modules/services/databases/openldap.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 9822af718456..97fd2393128b 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -269,6 +269,10 @@ in {
           "-h" (lib.concatStringsSep " " cfg.urlList)
         ]);
         Type = "notify";
+        # Fixes an error where openldap attempts to notify from a thread
+        # outside the main process:
+        #   Got notification message from PID 6378, but reception only permitted for main PID 6377
+        NotifyAccess = "all";
         PIDFile = cfg.settings.attrs.olcPidFile;
       };
     };
