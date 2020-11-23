From: "Viktor Kleen" <viktor@kleen.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix: make postfix.enableSmtp work again
Date: Mon, 23 Nov 2020 23:47:38 +0000
Message-ID: <104721.patch.6216c843ed79@nixpkgs.nixlore.dev>
In-Reply-To: <104721@nixpkgs.nixlore.dev>
References: <104721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104721/commits/6216c843ed79b5bc09a5f2cf522a0cfe7a21091b
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes issue #104715.
---
 nixos/modules/services/mail/postfix.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index fd4d16cdc37b..319b3b638444 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -834,12 +834,6 @@ in
       };
 
       services.postfix.masterConfig = {
-        smtp_inet = {
-          name = "smtp";
-          type = "inet";
-          private = false;
-          command = "smtpd";
-        };
         pickup = {
           private = false;
           wakeup = 60;
@@ -921,6 +915,12 @@ in
           in concatLists (mapAttrsToList mkKeyVal cfg.submissionOptions);
         };
       } // optionalAttrs cfg.enableSmtp {
+        smtp_inet = {
+          name = "smtp";
+          type = "inet";
+          private = false;
+          command = "smtpd";
+        };
         smtp = {};
         relay = {
           command = "smtp";
