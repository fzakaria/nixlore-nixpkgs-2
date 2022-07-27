From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-client: add LibreSSL 3.5 compatibility patch
Date: Wed, 27 Jul 2022 17:12:25 +0000
Message-ID: <183118.patch.4c589a926132@nixpkgs.nixlore.dev>
In-Reply-To: <183118@nixpkgs.nixlore.dev>
References: <183118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183118/commits/4c589a926132de94a5d9889ac306378985776d2c
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSSL and OpenSSL used to have a slight incompatibility up to
LibreSSL 3.4. To be compatible with both, acme-client used to have a
macro that expanded differently for LibreSSL and OpenSSL. But in
LibreSSL 3.5, LibreSSL adopted OpenSSL's interface. The compatibility
macro now actually breaks the build when building against LibreSSL 3.5.

For now it's not a problem that acme-client is incompatible with
LibreSSL 3.5, but 3.4 will stop being supported in October (1 year after
the OpenBSD 7.0 release on 2021-10-14), so make sure that we can use the
latest LibreSSL versions.

I also submitted this patch upstream [1].

[1]: https://lists.sr.ht/~graywolf/public-inbox/%3C78e2881e-05ea-ebe2-6d40-5504041c5c4d%40veniogames.com%3E
---
 pkgs/tools/networking/acme-client/default.nix |  4 ++
 .../acme-client/libressl-3.5-compat.patch     | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/acme-client/libressl-3.5-compat.patch

diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
index 427bcd622332..3979dbe2303c 100644
--- a/pkgs/tools/networking/acme-client/default.nix
+++ b/pkgs/tools/networking/acme-client/default.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-rIeWZSOT+nPzLf2mDtOkN/wmCGffG4H6PCQb2Vxbxxk=";
   };
 
+  patches = [
+    ./libressl-3.5-compat.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
diff --git a/pkgs/tools/networking/acme-client/libressl-3.5-compat.patch b/pkgs/tools/networking/acme-client/libressl-3.5-compat.patch
new file mode 100644
index 000000000000..4cdf26deaed9
--- /dev/null
+++ b/pkgs/tools/networking/acme-client/libressl-3.5-compat.patch
@@ -0,0 +1,59 @@
+From bdeaad4625a4821c18615b0e34530d3fdb2dff4d Mon Sep 17 00:00:00 2001
+From: Ruud van Asseldonk <dev@veniogames.com>
+Date: Sat, 23 Jul 2022 11:58:41 +0200
+Subject: [PATCH] Fix compatibility with LibreSSL 3.5
+
+LibreSSL 3.5 supports the same interface as OpenSSL. This breaks
+compatibility with LibreSSL 3.4, which does not support this interface,
+but if you are using a recent acme-client, you should probably also be
+using a recent LibreSSL.
+---
+ usr.sbin/acme-client/acctproc.c | 16 ++++------------
+ 1 file changed, 4 insertions(+), 12 deletions(-)
+
+diff --git a/usr.sbin/acme-client/acctproc.c b/usr.sbin/acme-client/acctproc.c
+index d1384fb..8b4c057 100644
+--- a/usr.sbin/acme-client/acctproc.c
++++ b/usr.sbin/acme-client/acctproc.c
+@@ -28,14 +28,6 @@
+ #include <openssl/rand.h>
+ #include <openssl/err.h>
+ 
+-#ifdef LIBRESSL_VERSION_NUMBER
+-# define COMPAT_OPENSSL_get0_n(r) (r->n)
+-# define COMPAT_OPENSSL_get0_e(r) (r->e)
+-#else
+-# define COMPAT_OPENSSL_get0_n(r) (RSA_get0_n(r))
+-# define COMPAT_OPENSSL_get0_e(r) (RSA_get0_e(r))
+-#endif
+-
+ #if OPENSSL_VERSION_MAJOR >= 3
+ # include <openssl/core_names.h>
+ #endif
+@@ -102,9 +94,9 @@ op_thumb_rsa(EVP_PKEY *pkey)
+ 
+ 	if ((r = EVP_PKEY_get0_RSA(pkey)) == NULL)
+ 		warnx("EVP_PKEY_get0_RSA");
+-	else if ((n = COMPAT_OPENSSL_get0_n(r)) == NULL)
++	else if ((n = RSA_get0_n(r)) == NULL)
+ 		warnx("bn2string");
+-	else if ((e = COMPAT_OPENSSL_get0_e(r)) == NULL)
++	else if ((e = RSA_get0_e(r)) == NULL)
+ 		warnx("bn2string");
+ #endif
+ 	else if ((mod = bn2string(n)) == NULL)
+@@ -259,9 +251,9 @@ op_sign_rsa(char **prot, EVP_PKEY *pkey, const char *nonce, const char *url)
+ #else
+ 	if ((r = EVP_PKEY_get0_RSA(pkey)) == NULL)
+ 		warnx("EVP_PKEY_get0_RSA");
+-	else if ((n = COMPAT_OPENSSL_get0_n(r)) == NULL)
++	else if ((n = RSA_get0_n(r)) == NULL)
+ 		warnx("bn2string");
+-	else if ((e = COMPAT_OPENSSL_get0_e(r)) == NULL)
++	else if ((e = RSA_get0_e(r)) == NULL)
+ 		warnx("bn2string");
+ #endif
+ 	else if ((mod = bn2string(n)) == NULL)
+-- 
+2.37.1
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45f27c13f7f6..fbc74091acbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1079,7 +1079,6 @@ with pkgs;
 
   acme-client = callPackage ../tools/networking/acme-client {
     stdenv = gccStdenv;
-    libressl = libressl_3_4;
   };
 
   adrgen = callPackage ../tools/misc/adrgen { };
