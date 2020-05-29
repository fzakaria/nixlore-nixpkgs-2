From: "Benjamin Asbach" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: refactored tls certificate configuration
Date: Fri, 29 May 2020 15:34:50 +0000
Message-ID: <89178.patch.a27789287831@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178/commits/a2778928783119a3dcc5e315bdda9948b3842f66
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change fixes #88817 and can be separated into following tasks:

## Encourage usage of encrypted connections for outgoing traffic
This was done by configuring a trust store and enabling opportunistic usage of tls for outgoing traffic.

## Depreaction of old configuration

## Removed client certificate configuration on server certificate configuration
Previously the ssl certificate and key were used for smtpd (incoming mail) and for smtp (ougoing) mail.
Using a certifcate for outgoing mail traffic is quite uncommon and most likely not wanted when setting `sslCert`. The postfix documentation request to configure certificates for outgoing traffic only when you "must present client TLS certificates".

`smtpd_tls_chain_files` was used in favour of `smtpd_tls_cert` and `smtpd_tls_key` since this is the postfix recommended configuration since `3.4`.
---
 nixos/doc/manual/release-notes/rl-2009.xml | 19 ++++++++
 nixos/modules/services/mail/postfix.nix    | 50 +++++++++++-----------
 2 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 41f9665a3cd5..4539160db32d 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -18,6 +18,25 @@
   </para>
 
   <itemizedlist>
+   <listitem>
+    <para>
+     <varname>services.postfix.sslCACert</varname>, <varname>services.postfix.sslCert</varname> and <varname>services.postfix.sslKey</varname> were deprecated since
+     they were used to configure tls for incoming as well as outgoing traffic which is most likely not intended.
+    </para>
+    <para>
+     <varname>services.postfix.sslCACert</varname> was replaced by <varname>services.postfix.clientTlsCAFile</varname> which now defaults to system certifcate authorities.
+     In addition opportunistic tls was enabled for outgoing mail traffic.
+    </para>
+    <para>
+     <varname>services.postfix.sslCert</varname> was replaced by <varname>services.postfix.tlsChainFiles</varname> to configure server tls certifcates. Note in case certifcate and key are seperate files list key file first.
+    </para>
+    <para>
+     <varname>services.postfix.sslKey</varname> was replaced by <varname>services.postfix.tlsChainFiles</varname> to configure server tls key. Note in case certifcate and key are seperate files list key file first.
+    </para>
+    <para>
+     Note: Client certificates were not replaced since this kind of configuration is rarely used. If there's a need to configure client certifactes use <varname>services.postfix.extraConfig</varname>.
+    </para>
+   </listitem>
    <listitem>
     <para>
      Support is planned until the end of April 2021, handing over to 21.03.
diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 608f64a68fb0..5495ed1dba9a 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -466,22 +466,18 @@ in
         ";
       };
 
-      sslCert = mkOption {
+      clientTlsCAFile = mkOption {
         type = types.str;
-        default = "";
-        description = "SSL certificate to use.";
+        default = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+        description = "File containing trusted certification authorities (CA) to verify certificates of mailservers contacted for mail delivery.
+        Defaults to NixOS trusted certification authorities.";
       };
 
-      sslCACert = mkOption {
-        type = types.str;
-        default = "";
-        description = "SSL certificate of CA.";
-      };
-
-      sslKey = mkOption {
-        type = types.str;
-        default = "";
-        description = "SSL key to use.";
+      tlsChainFiles = mkOption {
+        type = types.nullOr (types.listOf types.str);
+        default = null;
+        description = "List of one or more PEM files, each holding one or more private keys directly followed by a corresponding certificate chain.
+        Each key must appear immediately before the corresponding certificate, optionally followed by additional issuer certificates that complete the certificate chain for that key.";
       };
 
       recipientDelimiter = mkOption {
@@ -771,18 +767,13 @@ in
         recipient_canonical_classes = [ "envelope_recipient" ];
       }
       // optionalAttrs cfg.enableHeaderChecks { header_checks = [ "regexp:/etc/postfix/header_checks" ]; }
-      // optionalAttrs (cfg.sslCert != "") {
-        smtp_tls_CAfile = cfg.sslCACert;
-        smtp_tls_cert_file = cfg.sslCert;
-        smtp_tls_key_file = cfg.sslKey;
-
-        smtp_use_tls = true;
-
-        smtpd_tls_CAfile = cfg.sslCACert;
-        smtpd_tls_cert_file = cfg.sslCert;
-        smtpd_tls_key_file = cfg.sslKey;
-
-        smtpd_use_tls = true;
+      // optionalAttrs (cfg.clientTlsCAFile != "") {
+        smtp_tls_CAfile = cfg.clientTlsCAFile;
+        smtp_tls_security_level = "may";
+      }
+      // optionalAttrs (cfg.tlsChainFiles != null) {
+        smtpd_tls_chain_files = concatStringsSep "," cfg.tlsChainFiles;
+        smtpd_tls_security_level = "may";
       };
 
       services.postfix.masterConfig = {
@@ -900,4 +891,13 @@ in
       services.postfix.mapFiles.client_access = checkClientAccessFile;
     })
   ]);
+
+  imports = [
+   (mkRemovedOptionModule [ "services" "postfix" "sslCACert" ]
+     "services.postfix.sslCACert was replaced by services.postfix.clientTlsCAFile. In case you intend to add trusted server CA use services.postfix.extraConfig.")
+   (mkRemovedOptionModule [ "services" "postfix" "sslCert" ]
+     "services.postfix.sslCert was replaced by services.postfix.tlsChainFiles. Ensure that you list key and certficate in right order.")
+   (mkRemovedOptionModule [ "services" "postfix" "sslKey" ]
+     "services.postfix.sslKey was replaced by services.postfix.tlsChainFiles. Ensure that you list key and certficate in right order.")
+  ];
 }
