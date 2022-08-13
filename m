From: "Nash Pillai" <nash.pillai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme/doc: fix example config
Date: Sat, 13 Aug 2022 08:19:08 +0000
Message-ID: <186405.patch.e670be0b99d5@nixpkgs.nixlore.dev>
In-Reply-To: <186405@nixpkgs.nixlore.dev>
References: <186405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186405/commits/e670be0b99d5de11a260fc071812544143ec3028
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/doc.xml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/acme/doc.xml b/nixos/modules/security/acme/doc.xml
index f623cc509be6..ac332dc4629c 100644
--- a/nixos/modules/security/acme/doc.xml
+++ b/nixos/modules/security/acme/doc.xml
@@ -67,6 +67,9 @@
 <programlisting>
 <xref linkend="opt-security.acme.acceptTerms" /> = true;
 <xref linkend="opt-security.acme.defaults.email" /> = "admin+acme@example.com";
+# We can also add a different vhost and reuse the same certificate
+# but we have to append extraDomainNames manually.
+<link linkend="opt-security.acme.certs._name_.extraDomainNames">security.acme.certs."foo.example.com".extraDomainNames</link> = [ "baz.example.com" ];
 services.nginx = {
   <link linkend="opt-services.nginx.enable">enable</link> = true;
   <link linkend="opt-services.nginx.virtualHosts">virtualHosts</link> = {
@@ -80,9 +83,6 @@ services.nginx = {
       };
     };
 
-    # We can also add a different vhost and reuse the same certificate
-    # but we have to append extraDomainNames manually.
-    <link linkend="opt-security.acme.certs._name_.extraDomainNames">security.acme.certs."foo.example.com".extraDomainNames</link> = [ "baz.example.com" ];
     "baz.example.com" = {
       <link linkend="opt-services.nginx.virtualHosts._name_.forceSSL">forceSSL</link> = true;
       <link linkend="opt-services.nginx.virtualHosts._name_.useACMEHost">useACMEHost</link> = "foo.example.com";
