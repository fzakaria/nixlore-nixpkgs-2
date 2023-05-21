From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] spamassassin: add dependencies from SpamAssassin core
Date: Sun, 21 May 2023 18:56:12 +0000
Message-ID: <233282.patch.16663f620a4f@nixpkgs.nixlore.dev>
In-Reply-To: <233282@nixpkgs.nixlore.dev>
References: <233282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233282/commits/16663f620a4f649e8ace1c1fd85458eadf487ea7
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These modules are all used by SpamAssassin in some way or another, in
some cases optional depending on what plugins you have loaded.
---
 pkgs/servers/mail/spamassassin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/mail/spamassassin/default.nix b/pkgs/servers/mail/spamassassin/default.nix
index fd8acd7d9a6c..774558932c88 100644
--- a/pkgs/servers/mail/spamassassin/default.nix
+++ b/pkgs/servers/mail/spamassassin/default.nix
@@ -14,6 +14,8 @@ perlPackages.buildPerlPackage rec {
     HTMLParser NetCIDRLite NetDNS NetAddrIP DBFile HTTPDate MailDKIM LWP
     LWPProtocolHttps IOSocketSSL DBI EncodeDetect IPCountry NetIdent
     Razor2ClientAgent MailSPF NetDNSResolverProgrammable Socket6
+    ArchiveZip EmailAddressXS NetLibIDN2 MaxMindDBReader GeoIP MailDMARC
+    MaxMindDBReaderXS
   ]);
 
   # Enabling 'taint' mode is desirable, but that flag disables support
