From: "Wanja Zaeske" <wanja.zaeske@dlr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] samba: etc
Date: Mon, 02 Jan 2023 19:13:56 +0000
Message-ID: <208790.patch.02ac56195328@nixpkgs.nixlore.dev>
In-Reply-To: <208790@nixpkgs.nixlore.dev>
References: <208790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208790/commits/02ac561953285d0a0f69067010f6e5e4001979b1
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes samba use the nix vendored `talloc` instead of compiling its own,
bundleded version. This fixes an issue where the library may be initialized
with different magic numbers, resulting in segfaults. See in
https://github.com/NixOS/nixpkgs/issues/205859 for further detail.
---
 pkgs/servers/samba/4.x.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 4a76fd22c93c..fa7b3db4c8f2 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -21,9 +21,12 @@
 , libunwind
 , systemd
 , samba
+, talloc
 , jansson
+, ldb
 , libtasn1
 , tdb
+, tevent
 , libxcrypt
 , cmocka
 , rpcsvc-proto
@@ -99,8 +102,11 @@ stdenv.mkDerivation rec {
     zlib
     libunwind
     gnutls
+    ldb
+    talloc
     libtasn1
     tdb
+    tevent
     libxcrypt
   ] ++ optionals stdenv.isLinux [ liburing systemd ]
     ++ optionals enableLDAP [ openldap.dev python3Packages.markdown ]
@@ -140,6 +146,7 @@ stdenv.mkDerivation rec {
   ++ optionals (!enableLDAP) [
     "--without-ldap"
     "--without-ads"
+    "--bundled-libraries=!ldb,!pyldb-util!talloc,!pytalloc-util,!tevent,!tdb,!pytdb"
   ] ++ optional enableProfiling "--with-profiling-data"
     ++ optional (!enableAcl) "--without-acl-support"
     ++ optional (!enablePam) "--without-pam"
