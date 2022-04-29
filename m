From: "shirenn" <shirenn@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postscreen typo correction - commit to be squash at merge
Date: Fri, 29 Apr 2022 11:55:32 +0000
Message-ID: <170899.patch.d9a1b45aa151@nixpkgs.nixlore.dev>
In-Reply-To: <170899@nixpkgs.nixlore.dev>
References: <170899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170899/commits/d9a1b45aa151f4fa852861c176b0165b73990e83
X-GitHub-Login: shirenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 05f4759b9a55..f49719b24119 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -937,14 +937,14 @@ in
             mkKeyVal = opt: val: [ "-o" (opt + "=" + val) ];
           in concatLists (mapAttrsToList mkKeyVal cfg.submissionOptions);
         };
-      } // optionalAttrs useSmtp && !(cfg.enablePostscreen) {
+      } // optionalAttrs (useSmtp && !cfg.enablePostscreen) {
         smtp_inet = {
           name = "smtp";
           type = "inet";
           private = false;
           command = "smtpd";
         };
-      } // optionalAttrs useSmtp && cfg.enablePostscreen {
+      } // optionalAttrs (useSmtp && cfg.enablePostscreen) {
         smtpd = {
           type = "pass";
         };
@@ -952,7 +952,7 @@ in
           name = "smtp";
           type = "inet";
           private = false;
-          command = "smtpd";
+          command = "postscreen";
           maxproc = 1;
         };
         tlsproxy = {
