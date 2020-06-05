From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: Add autoexpunge option for mailboxes
Date: Fri, 05 Jun 2020 19:03:52 +0000
Message-ID: <89561.patch.042a01a8a6e2@nixpkgs.nixlore.dev>
In-Reply-To: <89561@nixpkgs.nixlore.dev>
References: <89561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89561/commits/042a01a8a6e2af9f7d71023956c2d9a1f6b3adb6
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 9fbf0c19752c..cf0c92575e3d 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -127,6 +127,8 @@ let
       auto = ${toString mailbox.auto}
   '' + optionalString (mailbox.specialUse != null) ''
     special_use = \${toString mailbox.specialUse}
+  '' + optionalString (mailbox.autoexpunge != null) ''
+    autoexpunge = ${toString mailbox.autoexpunge}
   '' + "}";
 
   mailboxes = { ... }: {
@@ -142,6 +144,12 @@ let
         example = "subscribe";
         description = "Whether to automatically create or create and subscribe to the mailbox or not.";
       };
+      autoexpunge = mkOption {
+        type = types.nullOr (types.strMatching ''[0-9]+([wdhms]|weeks|days|hours|mins|secs)'');
+        default = null;
+        example = "30d";
+        description = "When to automatically expunge messages from this mailbox. Processed on disconnect.";
+      };
       specialUse = mkOption {
         type = types.nullOr (types.enum [ "All" "Archive" "Drafts" "Flagged" "Junk" "Sent" "Trash" ]);
         default = null;
