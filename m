From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] squid: Address security advisories 2022.1 and 2022.2
Date: Fri, 14 Oct 2022 17:03:37 +0000
Message-ID: <196019.patch.41b9c7c14a37@nixpkgs.nixlore.dev>
In-Reply-To: <196019@nixpkgs.nixlore.dev>
References: <196019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196019/commits/41b9c7c14a37689c3eeb19a1ce2828225427c920
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2022-41317, CVE-2022-41318
---
 pkgs/servers/squid/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
index 70b9c869f116..7283c7c50223 100644
--- a/pkgs/servers/squid/default.nix
+++ b/pkgs/servers/squid/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, perl, openldap, pam, db, cyrus_sasl, libcap
-, expat, libxml2, openssl, pkg-config, systemd
+, expat, libxml2, openssl, pkg-config, systemd, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -11,6 +11,22 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-300xCpFmOuWcKbD4GD8iYjxeb3MYaa95OAWYerlMpBw=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/squid-cache/squid/security/advisories/GHSA-rcg9-7fqm-83mq
+      # https://www.openwall.com/lists/oss-security/2022/09/23/1
+      name = "CVE-2022-41317.patch";
+      url = "http://www.squid-cache.org/Versions/v5/changesets/SQUID-2022_1.patch";
+      hash = "sha256-lFX7dxEs0Gc1RFJVx5HHsslPQM8pwwAFi/W1Jc7PwK0=";
+    })
+    (fetchpatch {
+      # https://www.openwall.com/lists/oss-security/2022/09/23/2
+      name = "CVE-2022-41318.patch";
+      url = "http://www.squid-cache.org/Versions/v5/changesets/SQUID-2022_2.patch";
+      hash = "sha256-wWXNTTk6K6MMn1+sdHSXwGRqADM4sC1puvwAlmw/fwU=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     perl openldap db cyrus_sasl expat libxml2 openssl
