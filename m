From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/public-inbox: spamcheck setting needs to be set
Date: Mon, 05 Jun 2023 19:14:29 +0000
Message-ID: <236136.patch.1194b13a33fa@nixpkgs.nixlore.dev>
In-Reply-To: <236136@nixpkgs.nixlore.dev>
References: <236136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236136/commits/1194b13a33fa40b1b3161c73b52d9443dee6fbf3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/public-inbox.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index 8bf8cd6eab3a..c2c77322a7a2 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -303,6 +303,22 @@ in
             };
           };
         };
+        options.publicinboxmda.spamcheck = mkOption {
+          type = with types; enum [ "spamc" "none" ];
+          default = "none";
+          description = lib.mdDoc ''
+            If set to spamc, {manpage}`public-inbox-watch(1)` will filter spam
+            using SpamAssassin. This is currently not working in NixOS.
+          '';
+        };
+        options.publicinboxwatch.spamcheck = mkOption {
+          type = with types; enum [ "spamc" "none" ];
+          default = "none";
+          description = lib.mdDoc ''
+            If set to spamc, {manpage}`public-inbox-watch(1)` will filter spam
+            using SpamAssassin. This is currently not working in NixOS.
+          '';
+        };
         options.publicinboxwatch.watchspam = mkOption {
           type = with types; nullOr str;
           default = null;
