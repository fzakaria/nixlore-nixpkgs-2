From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/opensmtpd: Add missing brackets in config
Date: Wed, 22 Sep 2021 18:51:48 +0000
Message-ID: <138989.patch.d682b7419380@nixpkgs.nixlore.dev>
In-Reply-To: <138989@nixpkgs.nixlore.dev>
References: <138989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138989/commits/d682b7419380c879d3f07c5bebb5cf9393338d8a
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this commit, you end up missing the sendmail suid wrapper,
because the "program" attribute would not override the right thing.
---
 nixos/modules/services/mail/opensmtpd.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index dc209e8add4e..6db1af077756 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -110,8 +110,9 @@ in {
       source = "${cfg.package}/bin/smtpctl";
     };
 
-    services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail
-      security.wrappers.smtpctl // { program = "sendmail"; };
+    services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail (
+      security.wrappers.smtpctl // { program = "sendmail"; }
+    );
 
     systemd.tmpfiles.rules = [
       "d /var/spool/smtpd 711 root - - -"
