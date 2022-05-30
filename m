From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyrus-sasl: find config files in /etc
Date: Mon, 30 May 2022 04:25:15 +0000
Message-ID: <175418.patch.c3ea936b3b4c@nixpkgs.nixlore.dev>
In-Reply-To: <175418@nixpkgs.nixlore.dev>
References: <175418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175418/commits/c3ea936b3b4c0e29617eac105ac39b8a8b9c99d8
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, the cyrus-sasl library would look for
per-application library config files in the package directory.  That
doesn't seem correct, considering that these config files are, um,
per-application, not global for all users of the library.  Not sure
why no-one else noticed this before...
---
 pkgs/development/libraries/cyrus-sasl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/cyrus-sasl/default.nix b/pkgs/development/libraries/cyrus-sasl/default.nix
index be20a9b1678d..493426a6b579 100644
--- a/pkgs/development/libraries/cyrus-sasl/default.nix
+++ b/pkgs/development/libraries/cyrus-sasl/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     "--with-openssl=${openssl.dev}"
     "--with-plugindir=${placeholder "out"}/lib/sasl2"
     "--with-saslauthd=/run/saslauthd"
+    "--with-configdir=/etc/sasl2"
     "--enable-login"
     "--enable-shared"
   ] ++ lib.optional enableLdap "--with-ldap=${openldap.dev}";
