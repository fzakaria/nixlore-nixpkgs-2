From: "quantmint" <quantmint@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: add DNSOverTLS option
Date: Thu, 29 Jul 2021 13:48:35 +0000
Message-ID: <131953.patch.12cb05aa9813@nixpkgs.nixlore.dev>
In-Reply-To: <131953@nixpkgs.nixlore.dev>
References: <131953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131953/commits/12cb05aa98130cddd459dfc5c54a5719c03bdd34
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index a6fc07da0abb..36f3c369f6f9 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -118,6 +118,48 @@ in
       '';
     };
 
+    services.resolved.dnsovertls = mkOption {
+      default = "false";
+      example = "true";
+      type = types.enum [ "true" "opportunistic" "false" ];
+      description = ''
+        If set to
+        <variablelist>
+        <varlistentry>
+          <term><literal>"true"</literal></term>
+          <listitem><para>
+            all connections to the server will be encrypted.
+            Note that this mode requires a DNS server that supports
+            DNS-over-TLS and has a valid certificate. If the hostname
+            was specified using the format "address#server_name"
+            it is used to validate its certificate and also to enable
+            Server Name Indication (SNI) when opening a TLS connection.
+            Otherwise the certificate is checked against the server's
+            IP. If the DNS server does not support DNS-over-TLS all
+            DNS requests will fail.
+          </para></listitem>
+        </varlistentry>
+        <varlistentry>
+          <term><literal>"opportunistic"</literal></term>
+          <listitem><para>
+            DNS request are attempted to send encrypted with DNS-over-TLS.
+            If the DNS server does not support TLS, DNS-over-TLS is disabled.
+            Note that this mode makes DNS-over-TLS vulnerable to "downgrade"
+            attacks, where an attacker might be able to trigger a downgrade
+            to non-encrypted mode by synthesizing a response that suggests
+            DNS-over-TLS was not supported.
+            </para></listitem>
+        </varlistentry>
+        <varlistentry>
+          <term><literal>"false"</literal></term>
+          <listitem><para>
+            DNS lookups are send over UDP.
+          </para></listitem>
+        </varlistentry>
+        </variablelist>
+      '';
+    };
+
     services.resolved.extraConfig = mkOption {
       default = "";
       type = types.lines;
@@ -164,6 +206,7 @@ in
           "Domains=${concatStringsSep " " cfg.domains}"}
         LLMNR=${cfg.llmnr}
         DNSSEC=${cfg.dnssec}
+        DNSOverTLS=${cfg.dnsovertls}
         ${config.services.resolved.extraConfig}
       '';
 
