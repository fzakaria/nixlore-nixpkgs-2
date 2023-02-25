From: "TQ Hirsch" <thequux@thequux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pdns, pdns-recurser: Look for configuration in /etc
Date: Sat, 25 Feb 2023 16:28:52 +0000
Message-ID: <218280.patch.64e3b6239b65@nixpkgs.nixlore.dev>
In-Reply-To: <218280@nixpkgs.nixlore.dev>
References: <218280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280/commits/64e3b6239b658a7ce1ce316330fe3c7d018da089
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the respective management tools to find the config file
without manually specifying it on each invocation.
---
 pkgs/servers/dns/pdns-recursor/default.nix | 3 +++
 pkgs/servers/dns/pdns/default.nix          | 6 ++++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
index aec253d26ed1..c8da5d9de60c 100644
--- a/pkgs/servers/dns/pdns-recursor/default.nix
+++ b/pkgs/servers/dns/pdns-recursor/default.nix
@@ -21,8 +21,11 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-reproducible"
     "--enable-systemd"
+    "sysconfdir=/etc/powerdns-recursor"
   ];
 
+  installFlags = [ "sysconfdir=$(out)/etc/powerdns-recursor" ];
+
   enableParallelBuilding = true;
 
   passthru.tests = {
diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
index b41e4df5242a..e998a1e5cf98 100644
--- a/pkgs/servers/dns/pdns/default.nix
+++ b/pkgs/servers/dns/pdns/default.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-libsodium"
     "--with-sqlite3"
     "--with-libcrypto=${openssl.dev}"
+    "sysconfdir=/etc/powerdns"
   ];
 
   # nix destroy with-modules arguments, when using configureFlags
@@ -79,6 +80,11 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  # We want the various utilities to look for the powerdns config in
+  # /etc/powerdns, but to actually install the sample config file in
+  # $out
+  installFlags = [ "sysconfdir=$(out)/etc/powerdns" ];
+
   enableParallelBuilding = true;
   doCheck = true;
 
