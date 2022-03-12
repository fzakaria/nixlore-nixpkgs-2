From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Sat, 12 Mar 2022 07:42:51 +0000
Message-ID: <150898.c1065834727@nixpkgs.nixlore.dev>
In-Reply-To: <150898@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#issuecomment-1065834727
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this issue is that the statically linked boringssl (required by lsquic) overrides OpenSSL’s CA certificate file location.

It can be fixed either by patching boringssl (like in https://github.com/NixOS/nixpkgs/pull/145882) or by setting the `SSL_CERT_FILE` environment variable (like @squalus pointed out in https://github.com/NixOS/nixpkgs/pull/145882#issuecomment-972104021).

Patching boringssl
```diff
diff --git a/pkgs/servers/invidious/lsquic.nix b/pkgs/servers/invidious/lsquic.nix
index e44e41cee09..50f6d186705 100644
--- a/pkgs/servers/invidious/lsquic.nix
+++ b/pkgs/servers/invidious/lsquic.nix
@@ -9,6 +9,11 @@ let
       url = "https://boringssl.googlesource.com/boringssl";
       inherit (versions.boringssl) rev sha256;
     };
+
+    patches = (old.patches or [ ]) ++ [
+      # Use /etc/ssl/certs/ca-certificates.crt instead of /etc/ssl/cert.pem
+      ./use-etc-ssl-certs.patch
+    ];
   });
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/servers/invidious/use-etc-ssl-certs.patch b/pkgs/servers/invidious/use-etc-ssl-certs.patch
new file mode 100644
index 00000000000..ea62378008d
--- /dev/null
+++ b/pkgs/servers/invidious/use-etc-ssl-certs.patch
@@ -0,0 +1,13 @@
+diff --git a/crypto/x509/x509_def.c b/crypto/x509/x509_def.c
+index d2bc3e5c1..329580075 100644
+--- a/crypto/x509/x509_def.c
++++ b/crypto/x509/x509_def.c
+@@ -67,7 +67,7 @@
+
+ #define X509_CERT_AREA          OPENSSLDIR
+ #define X509_CERT_DIR           OPENSSLDIR "/certs"
+-#define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
++#define X509_CERT_FILE          "/etc/ssl/certs/ca-certificates.crt"
+ #define X509_PRIVATE_DIR        OPENSSLDIR "/private"
+ #define X509_CERT_DIR_EVP        "SSL_CERT_DIR"
+ #define X509_CERT_FILE_EVP       "SSL_CERT_FILE"
```
Setting the SSL_CERT_FILE environment variable with a wrapper
```diff
diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 14eed9a3be7..3c2a0927406 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -1,4 +1,4 @@
-{ lib, crystal, fetchFromGitHub, librsvg, pkg-config, libxml2, openssl, shards, sqlite, lsquic, videojs, nixosTests }:
+{ lib, crystal, fetchFromGitHub, librsvg, pkg-config, makeWrapper, libxml2, openssl, shards, sqlite, lsquic, videojs, nixosTests }:
 let
   # When updating, always update the following:
   #  * the git revision
@@ -56,7 +56,7 @@ crystal.buildCrystalPackage rec {
           --replace 'Process.run(%(rsvg-convert' 'Process.run(%(${lib.getBin librsvg}/bin/rsvg-convert'
     '';

-  nativeBuildInputs = [ pkg-config shards ];
+  nativeBuildInputs = [ makeWrapper pkg-config shards ];
   buildInputs = [ libxml2 openssl sqlite ];

   format = "crystal";
@@ -77,6 +77,9 @@ crystal.buildCrystalPackage rec {
   '';

   postInstall = ''
+    wrapProgram $out/bin/invidious \
+        --set SSL_CERT_FILE "/etc/ssl/certs/ca-bundle.crt" \
+
     mkdir -p $out/share/invidious/config

     # Copy static parts
```
Applying any of those patches fixed the problem for me.
