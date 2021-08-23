From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] postfixadmin: review additions
Date: Mon, 23 Aug 2021 18:30:59 +0000
Message-ID: <135463.patch.862dd4ef5800@nixpkgs.nixlore.dev>
In-Reply-To: <135463@nixpkgs.nixlore.dev>
References: <135463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135463/commits/862dd4ef5800e12f175fa62a0d0f7b337e00561e
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Linus Heckemann <git@sphalerite.org>
---
 nixos/modules/services/mail/postfixadmin.nix | 4 ++--
 pkgs/servers/postfixadmin/default.nix        | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/postfixadmin.nix b/nixos/modules/services/mail/postfixadmin.nix
index 9fd6630ee368..96aa24089870 100644
--- a/nixos/modules/services/mail/postfixadmin.nix
+++ b/nixos/modules/services/mail/postfixadmin.nix
@@ -30,9 +30,9 @@ in
 
     adminEmail = mkOption {
       type = types.str;
-      example = "postfixadmin.example.com";
+      example = "postmaster@example.com";
       description = ''
-        Define the Site Admin's email address below.
+        Defines the Site Admin's email address.
         This will be used to send emails from to create mailboxes and
         from Send Email / Broadcast message pages.
       '';
diff --git a/pkgs/servers/postfixadmin/default.nix b/pkgs/servers/postfixadmin/default.nix
index e2da40bbc291..8425b57b34d8 100644
--- a/pkgs/servers/postfixadmin/default.nix
+++ b/pkgs/servers/postfixadmin/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Web based virtual user administration interface for Postfix mail servers";
+    homepage = "https://postfixadmin.sourceforge.io/";
     maintainers = with stdenv.lib.maintainers; [ globin ];
     license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.all;
