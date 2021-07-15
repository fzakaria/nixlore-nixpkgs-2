From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/plausible: Default to disabling Erlang distribution features.
Date: Thu, 15 Jul 2021 18:21:51 +0000
Message-ID: <130297.patch.d4a8b4735bce@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297/commits/d4a8b4735bce98c748320672cef504421dd878da
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a safer default configuration, changing

* the Erlang Beam VM inter-node RPC port
* the Erlang EPMD port

to not listen to any sockets at all.
---
 nixos/modules/services/web-apps/plausible.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
index cf8fdb82d91d..32ed7fede64c 100644
--- a/nixos/modules/services/web-apps/plausible.nix
+++ b/nixos/modules/services/web-apps/plausible.nix
@@ -128,6 +128,13 @@ in {
     };
 
     erlang = {
+      enableDistribution = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable Erlang's distributed multi-machine features.
+        '';
+      };
       vmListenAddress = mkOption {
         default = "127.0.0.1";
         type = types.str;
@@ -140,6 +147,10 @@ in {
 
           The value given here is a normal IP address; it is translated
           to an Erlang IP address tuple by this module.
+
+          This setting has no effect if
+          <xref linkend="opt-services.plausible.erlang.enableDistribution" />
+          is <literal>false</literal>.
         '';
       };
       epmdListenAddress = mkOption {
@@ -151,6 +162,11 @@ in {
           <link xlink:href="https://erlang.org/doc/man/epmd.html#environment-variables">
             <literal>ERL_EPMD_ADDRESS</literal>
           </link>.
+          is <literal>false</literal>.
+
+          This setting has no effect if
+          <xref linkend="opt-services.plausible.erlang.enableDistribution" />
+          is <literal>false</literal>.
         '';
       };
     };
@@ -302,7 +318,9 @@ in {
             SMTP_HOST_SSL_ENABLED = boolToString cfg.mail.smtp.enableSSL;
 
             SELFHOST = "true";
-          } // (optionalAttrs (cfg.mail.smtp.user != null) {
+          } // (optionalAttrs (!cfg.erlang.enableDistribution) {
+            RELEASE_DISTRIBUTION = "none";
+          }) // (optionalAttrs (cfg.mail.smtp.user != null) {
             SMTP_USER_NAME = cfg.mail.smtp.user;
           });
 
