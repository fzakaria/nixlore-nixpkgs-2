From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: init at 0.7.0 and use in knot-dns
Date: Fri, 26 Aug 2022 11:01:14 +0000
Message-ID: <188383.c1228356216@nixpkgs.nixlore.dev>
In-Reply-To: <188383@nixpkgs.nixlore.dev>
References: <188383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188383#issuecomment-1228356216
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working this variant?
```diff
index 90372cc97a2..8c75eb1b8c5 100644
--- a/pkgs/development/libraries/ngtcp2/default.nix
+++ b/pkgs/development/libraries/ngtcp2/default.nix
@@ -1,10 +1,14 @@
 { lib, stdenv, fetchFromGitHub
 , autoreconfHook, pkg-config, file
-, libev, nghttp3, quictls
+, libev, nghttp3
 , cunit, ncurses
 , withJemalloc ? false, jemalloc
+, withGnutls ? false, gnutls
+, withQuictls ? true, quictls
 }:

+assert !(withGnutls && withQuictls);
+
 stdenv.mkDerivation rec {
   pname = "ngtcp2";
   version = "0.7.0";
@@ -19,9 +23,16 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" "doc" ];

   nativeBuildInputs = [ autoreconfHook pkg-config file ];
-  buildInputs = [ libev nghttp3 quictls ] ++ lib.optional withJemalloc jemalloc;
+
+  buildInputs = [ libev nghttp3 ]
+    ++ lib.optional withQuictls quictls
+    ++ lib.optional withGnutls gnutls
+    ++ lib.optional withJemalloc jemalloc;
+
   checkInputs = [ cunit ncurses ];

+  configureFlags = lib.optional withGnutls "--with-gnutls=yes";
+
   preConfigure = ''
     substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file
   '';
diff --git a/pkgs/servers/dns/knot-dns/default.nix b/pkgs/servers/dns/knot-dns/default.nix
index 23fefe80e76..fff31f86df3 100644
--- a/pkgs/servers/dns/knot-dns/default.nix
+++ b/pkgs/servers/dns/knot-dns/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, gnutls, liburcu, lmdb, libcap_ng, libidn2, libunistring
-, systemd, nettle, libedit, zlib, libiconv, libintl, libmaxminddb, libbpf, nghttp2, libmnl
+, systemd, nettle, libedit, zlib, libiconv, libintl, libmaxminddb, libbpf, ngtcp2, nghttp2, libmnl
 , autoreconfHook, nixosTests, knot-resolver
 }:

@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     gnutls liburcu libidn2 libunistring
     nettle libedit
     libiconv lmdb libintl
+    ngtcp2
     nghttp2 # DoH support in kdig
     libmaxminddb # optional for geoip module (it's tiny)
     # without sphinx &al. for developer documentation
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb0430ef58d..6d7576bacef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22657,7 +22657,10 @@ with pkgs;

   keycloak = callPackage ../servers/keycloak { };

-  knot-dns = callPackage ../servers/dns/knot-dns { };
+  knot-dns = callPackage ../servers/dns/knot-dns {
+    ngtcp2 = ngtcp2.override { withGnutls = true; withQuictls = false; };
+  };
+
   knot-resolver = callPackage ../servers/dns/knot-resolver {
     systemd = systemdMinimal; # in closure already anyway
   };
```
