From: "Patryk Wychowaniec" <wychowaniec.patryk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smtp-to-telegram: init at 2f1167e
Date: Sun, 27 Sep 2020 10:10:57 +0000
Message-ID: <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
In-Reply-To: <98933@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933/commits/8e135684a0209b7ae59b5f860a7e52b7745d34b5
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   2 +
 .../services/mail/smtp-to-telegram.nix        | 110 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/smtp-to-telegram.nix              |  63 ++++++++++
 .../servers/mail/smtp-to-telegram/default.nix |  23 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 201 insertions(+)
 create mode 100644 nixos/modules/services/mail/smtp-to-telegram.nix
 create mode 100644 nixos/tests/smtp-to-telegram.nix
 create mode 100644 pkgs/servers/mail/smtp-to-telegram/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ac40b6cbfd97..abfe3adec029 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -546,6 +546,8 @@
   ./services/mail/rss2email.nix
   ./services/mail/schleuder.nix
   ./services/mail/spamassassin.nix
+  ./services/mail/smtp-to-telegram.nix
+  ./services/mail/roundcube.nix
   ./services/mail/sympa.nix
   ./services/matrix/appservice-discord.nix
   ./services/matrix/appservice-irc.nix
diff --git a/nixos/modules/services/mail/smtp-to-telegram.nix b/nixos/modules/services/mail/smtp-to-telegram.nix
new file mode 100644
index 000000000000..620422c16d7b
--- /dev/null
+++ b/nixos/modules/services/mail/smtp-to-telegram.nix
@@ -0,0 +1,110 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.smtp-to-telegram;
+
+in
+
+{
+  meta = {
+    maintainers = with maintainers; [ patryk27 ];
+  };
+
+  ###### interface
+
+  options = {
+    services.smtp-to-telegram = {
+      enable = mkEnableOption (lib.mdDoc "SMTP server that forwards messages to Telegram");
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.smtp-to-telegram;
+        defaultText = lib.literalMD "pkgs.smtp-to-telegram";
+        description = lib.mdDoc "Which smtp-to-telegram derivation to use.";
+      };
+
+      messageTemplate = mkOption {
+        type = types.str;
+        default = "From: {from}\\nTo: {to}\\nSubject: {subject}\\n\\n{body}\\n\\n{attachments_details}";
+        description = lib.mdDoc ''
+          Template used to convert e-mails into Telegram messages.
+
+          Available variables: `from`, `to`, `subject`, `body`, `attachments_details`.
+        '';
+      };
+
+      smtpListen = mkOption {
+        type = types.str;
+        default = "127.0.0.1:2525";
+        description = lib.mdDoc "Address at which the SMTP server will be listening.";
+      };
+
+      smtpPrimaryHost = mkOption {
+        type = types.str;
+        default = config.networking.hostName;
+        defaultText = literalExpression "config.networking.hostName";
+        description = lib.mdDoc "Hostname at which the SMTP server will be listening.";
+      };
+
+      telegramApiPrefix = mkOption {
+        type = types.str;
+        default = "https://api.telegram.org/";
+        description = lib.mdDoc "Telegram API's URL; must end with a slash.";
+      };
+
+      telegramBotTokenFile = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          An absolute file path (outside of Nix-store) to a secret file containing your bot's token; required.
+
+          Please see <https://core.telegram.org> for more details.
+        '';
+      };
+
+      telegramChatIds = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = lib.mdDoc ''
+          Your chat's id; required.
+
+          Please see <https://core.telegram.org> for more details.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.smtp-to-telegram.enable {
+    assertions = [
+      {
+        assertion = cfg.telegramBotTokenFile != "";
+        message = "`config.services.smtp-to-telegram.telegramBotTokenFile` cannot be empty";
+      }
+      {
+        assertion = cfg.telegramChatIds != [ ];
+        message = "`config.services.smtp-to-telegram.telegramChatIds` cannot be empty";
+      }
+    ];
+
+    systemd.services.smtp-to-telegram = {
+      description = "smtp-to-telegram server";
+
+      script = ''
+        ${cfg.package}/bin/smtp_to_telegram \
+          --message-template "${cfg.messageTemplate}" \
+          --smtp-listen "${cfg.smtpListen}" \
+          --smtp-primary-host "${cfg.smtpPrimaryHost}" \
+          --telegram-api-prefix "${cfg.telegramApiPrefix}" \
+          --telegram-bot-token "$(${pkgs.coreutils}/bin/cat ${cfg.telegramBotTokenFile})" \
+          --telegram-chat-ids "${concatStringsSep "," cfg.telegramChatIds}"
+      '';
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6f056de2ed5c..00eed4e6ced2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -584,6 +584,7 @@ in {
   simple = handleTest ./simple.nix {};
   slurm = handleTest ./slurm.nix {};
   smokeping = handleTest ./smokeping.nix {};
+  smtp-to-telegram = handleTest ./smtp-to-telegram.nix {};
   snapcast = handleTest ./snapcast.nix {};
   snapper = handleTest ./snapper.nix {};
   soapui = handleTest ./soapui.nix {};
diff --git a/nixos/tests/smtp-to-telegram.nix b/nixos/tests/smtp-to-telegram.nix
new file mode 100644
index 000000000000..a8760bcac6a4
--- /dev/null
+++ b/nixos/tests/smtp-to-telegram.nix
@@ -0,0 +1,63 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "smtp-to-telegram";
+
+  meta = with lib.maintainers; {
+    maintainers = [ patryk27 ];
+  };
+
+  nodes = {
+    machine = { pkgs, ... }: {
+      environment.systemPackages =
+        let
+          sendTestMail = pkgs.writeScriptBin "send-test-mail" ''
+            #!${pkgs.python3.interpreter}
+            import smtplib, sys
+
+            with smtplib.SMTP('127.0.0.1:2525') as smtp:
+              smtp.sendmail('root@localhost', 'root@localhost', """
+                From: root@localhost
+                To: root@localhost
+                Subject: Test
+
+                Hello, World!
+              """)
+          '';
+
+        in
+        [ sendTestMail ];
+
+      services.nginx = {
+        enable = true;
+
+        virtualHosts.localhost = {
+          listen = [{
+            addr = "127.0.0.1";
+            port = 8080;
+          }];
+
+          locations."/bot123:cafebabe/sendMessage" = {
+            return = "200 '{ \"ok\": true }'";
+          };
+        };
+      };
+
+      services.smtp-to-telegram = {
+        enable = true;
+        telegramApiPrefix = "http://127.0.0.1:8080/";
+        telegramChatIds = [ "1234" ];
+
+        telegramBotTokenFile = toString (pkgs.writeText "secret-token.txt" ''
+          123:cafebabe
+        '');
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("nginx")
+    machine.wait_for_unit("smtp-to-telegram")
+    machine.succeed("send-test-mail")
+    machine.succeed("grep sendMessage /var/log/nginx/access.log")
+  '';
+})
diff --git a/pkgs/servers/mail/smtp-to-telegram/default.nix b/pkgs/servers/mail/smtp-to-telegram/default.nix
new file mode 100644
index 000000000000..003440c1cd6c
--- /dev/null
+++ b/pkgs/servers/mail/smtp-to-telegram/default.nix
@@ -0,0 +1,23 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule {
+  pname = "smtp-to-telegram";
+  version = "unstable-2022-11-06";
+  rev = "2f1167e45450151ec09f420ae6deb4a101ed1d30";
+
+  src = fetchFromGitHub {
+    owner = "KostyaEsmukov";
+    repo = "smtp_to_telegram";
+    rev = "2f1167e45450151ec09f420ae6deb4a101ed1d30";
+    hash = "sha256-7erh+Bpl4il5auQXg+00W1rjkxbuEKlkczHVKCfdkdg=";
+  };
+
+  vendorSha256 = "sha256-o1huUGDPJMJruA11ny8aAKZHkXg1ksqhzTaBeXpOFGA=";
+
+  meta = {
+    description = "SMTP server that forwards messages to Telegram";
+    homepage = "https://github.com/KostyaEsmukov/smtp_to_telegram";
+    maintainers = with lib.maintainers; [ patryk27 ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ad54e6d2ed0..637640575fc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24319,6 +24319,8 @@ with pkgs;
 
   rspamd = callPackage ../servers/mail/rspamd { };
 
+  smtp-to-telegram = callPackage ../servers/mail/smtp-to-telegram { };
+
   pfixtools = callPackage ../servers/mail/postfix/pfixtools.nix {
     gperf = gperf_3_0;
   };
