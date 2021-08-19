From: "Victor Nawothnig" <dminuoso+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dovecot: Allow any or no protocol
Date: Thu, 19 Aug 2021 10:13:13 +0000
Message-ID: <134782.patch.10933c5ccfaf@nixpkgs.nixlore.dev>
In-Reply-To: <134782@nixpkgs.nixlore.dev>
References: <134782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134782/commits/10933c5ccfafa8f38bfbe9e3b9b5c856f9b90cbe
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 1ccfb357750b..bac437c752dc 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -467,10 +467,6 @@ in
     ];
 
     assertions = [
-      {
-        assertion = intersectLists cfg.protocols [ "pop3" "imap" ] != [];
-        message = "dovecot needs at least one of the IMAP or POP3 listeners enabled";
-      }
       {
         assertion = (cfg.sslServerCert == null) == (cfg.sslServerKey == null)
         && (cfg.sslCACert != null -> !(cfg.sslServerCert == null || cfg.sslServerKey == null));
