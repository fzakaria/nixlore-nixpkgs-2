From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: add services.resolved.dnsovertls
Date: Wed, 08 Jun 2022 15:57:25 +0000
Message-ID: <176922.patch.09eecc423a4f@nixpkgs.nixlore.dev>
In-Reply-To: <176922@nixpkgs.nixlore.dev>
References: <176922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176922/commits/09eecc423a4fe2415145f91cd632922c7b2163be
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  8 ++++
 .../manual/release-notes/rl-2211.section.md   |  2 +
 nixos/modules/system/boot/resolved.nix        | 43 +++++++++++++++++++
 3 files changed, 53 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 4072a6f88c9c..a58037a051aa 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -322,6 +322,14 @@
           dbus service.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The option <literal>services.resolved.dnsovertls</literal> has
+          been added. If you enabled DNS over TLS via
+          <literal>services.resolved.extraConfig</literal> before,
+          consider using this option instead.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 3cc06bfd3dce..2954c04a434a 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -118,4 +118,6 @@ Use `configure.packages` instead.
 
 - There is a new module for the `xfconf` program (the Xfce configuration storage system), which has a dbus service.
 
+- The option `services.resolved.dnsovertls` has been added. If you enabled DNS over TLS via `services.resolved.extraConfig` before, consider using this option instead.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 21d3fab2f35d..eaf9dc02ef8f 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -119,6 +119,48 @@ in
       '';
     };
 
+    services.resolved.dnsovertls = mkOption {
+      default = "false";
+      example = "opportunistic";
+      type = types.enum [ "true" "opportunistic" "false" ];
+      description = ''
+        If set to
+        <variablelist>
+        <varlistentry>
+          <term><literal>"true"</literal></term>
+          <listitem><para>
+            If true all connections to the server will be encrypted. Note
+            that this mode requires a DNS server that supports DNS-over-TLS
+            and has a valid certificate. If the hostname was specified
+            by using the format format "address#server_name" it is used to
+            validate its certificate and also to enable Server Name
+            Indication (SNI) when opening a TLS connection. Otherwise the
+            certificate is checked against the server's IP. If the DNS
+            server does not support DNS-over-TLS all DNS requests will fail.
+          </para></listitem>
+        </varlistentry>
+        <varlistentry>
+          <term><literal>"opportunistic"</literal></term>
+          <listitem><para>
+            DNS request are attempted to send
+            encrypted with DNS-over-TLS. If the DNS server does not
+            support TLS, DNS-over-TLS is disabled. Note that this mode
+            makes DNS-over-TLS vulnerable to "downgrade" attacks, where
+            an attacker might be able to trigger a downgrade to
+            non-encrypted mode by synthesizing a response that suggests
+            DNS-over-TLS was not supported.
+          </para></listitem>
+        </varlistentry>
+        <varlistentry>
+          <term><literal>"false"</literal></term>
+          <listitem><para>
+            DNS lookups are sent over UDP.
+          </para></listitem>
+        </varlistentry>
+        </variablelist>
+      '';
+    };
+
     services.resolved.extraConfig = mkOption {
       default = "";
       type = types.lines;
@@ -165,6 +207,7 @@ in
           "Domains=${concatStringsSep " " cfg.domains}"}
         LLMNR=${cfg.llmnr}
         DNSSEC=${cfg.dnssec}
+        DNSOverTLS=${cfg.dnsovertls}
         ${config.services.resolved.extraConfig}
       '';
 
