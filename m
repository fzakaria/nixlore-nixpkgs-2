From: "Joseph Lucas" <lucas.jojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] AFAIK not working makemap fix
Date: Fri, 03 Sep 2021 21:20:50 +0000
Message-ID: <136632.patch.22e13b5844f5@nixpkgs.nixlore.dev>
In-Reply-To: <136632@nixpkgs.nixlore.dev>
References: <136632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136632/commits/22e13b5844f56ee4313e0e53859c99b88722e653
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opensmtpd.nix | 6 ++++++
 pkgs/servers/mail/opensmtpd/default.nix   | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index c838d3b949db..6bf13e21a154 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -108,6 +108,12 @@ in {
       source = "${cfg.package}/bin/smtpctl";
     };
 
+    security.wrappers.makemap = {
+      group = "smtpq";
+      setgid = true;
+      source = "${cfg.package}/bin/makemap";
+    };
+
     services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail security.wrappers.smtpctl;
 
     systemd.tmpfiles.rules = [
diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
index 72d4ca760e7e..7a2de1b35ca7 100644
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ b/pkgs/servers/mail/opensmtpd/default.nix
@@ -50,6 +50,10 @@ stdenv.mkDerivation rec {
     "localstatedir=\${TMPDIR}"
   ];
 
+  postInstall = ''
+    ln -s ./smtpctl $out/sbin/makemap
+  '';
+
   meta = with lib; {
     homepage = "https://www.opensmtpd.org/";
     description = ''
