From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netatalk: 3.1.13 -> 3.1.15
Date: Tue, 02 May 2023 05:33:56 +0000
Message-ID: <229409.patch.73e5eb89496c@nixpkgs.nixlore.dev>
In-Reply-To: <229409@nixpkgs.nixlore.dev>
References: <229409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229409/commits/73e5eb89496cfe0ea568e87af832d1ca4c2cc074
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  netatalk is maintained again!

  Remove the local patches, and many of the workarounds.

  Attempt to address #23895
---
 pkgs/tools/filesystems/netatalk/default.nix | 90 +--------------------
 1 file changed, 3 insertions(+), 87 deletions(-)

diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
index 07bab154f09a..a4e1b6d62c4d 100644
--- a/pkgs/tools/filesystems/netatalk/default.nix
+++ b/pkgs/tools/filesystems/netatalk/default.nix
@@ -20,86 +20,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netatalk";
-  version = "3.1.13";
+  version = "3.1.15";
 
   src = fetchurl {
     url = "mirror://sourceforge/netatalk/netatalk/netatalk-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-ia2mvP4bOa2U9YwjZlTR2UTyZFw+femLM3TgvTfV4F0=";
+    hash = "sha256-2NSlzA/Yaw2Q4BfWTB9GI+jNv72lcPxCOt4RUak9GfU=";
   };
 
   patches = [
     ./000-no-suid.patch
     ./001-omit-localstatedir-creation.patch
-    (fetchpatch {
-      name = "make-afpstats-python3-compatible.patch";
-      url = "https://github.com/Netatalk/Netatalk/commit/916b515705cf7ba28dc53d13202811c6e1fe6a9e.patch";
-      sha256 = "sha256-DAABpYjQPJLsQBhmtP30gA357w0Qn+AsnFgAeyDC/Rg=";
-    })
   ];
 
-  freeBSDPatches = [
-    # https://bugs.freebsd.org/263123
-    (fetchpatch {
-      name = "patch-etc_afpd_directory.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-etc_afpd_directory.c";
-      sha256 = "sha256-07YAJs+EtqGcFXbYHDLbILved1Ebtd8ukQepvzy6et0=";
-    })
-    (fetchpatch {
-      name = "patch-etc_afpd_file.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-etc_afpd_file.c";
-      sha256 = "sha256-T1WTNa2G6wxKtvMa/MCX3Vx6XZBHtU6w3enkdGuIWus=";
-    })
-    (fetchpatch {
-      name = "patch-etc_afpd_volume.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-etc_afpd_volume.c";
-      sha256 = "sha256-NOZNZGzA0hxrNkoLTvN64h40yApPbMH4qIfBTpQoI0s=";
-    })
-    (fetchpatch {
-      name = "patch-etc_cnid__dbd_cmd__dbd__scanvol.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-etc_cnid__dbd_cmd__dbd__scanvol.c";
-      sha256 = "sha256-5QV+tQDo8/XeKwH/e5+Ne+kEOl2uvRDbHMaWysIB6YU=";
-    })
-    (fetchpatch {
-      name = "patch-libatalk_adouble_ad__attr.c";
-      url =
-        "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_adouble_ad__attr.c";
-      sha256 = "sha256-Ose6BdilwBOmoYpm8Jat1B3biOXJj4y3U4T49zE0G7Y=";
-    })
-    (fetchpatch {
-      name = "patch-libatalk_adouble_ad__conv.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_adouble_ad__conv.c";
-      sha256 = "sha256-T27WlKVXosv4bX5Gek2bR2cVDYEee5qrH4mnL9ghbP8=";
-    })
-    (fetchpatch {
-      name = "patch-libatalk_adouble_ad__date.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_adouble_ad__date.c";
-      sha256 = "sha256-fkW5A+7R5fT3bukRfZaOwFo7AsyPaYajc1hIlDMZMnc=";
-    })
-    (fetchpatch {
-      name = "patch-libatalk_adouble_ad__flush.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_adouble_ad__flush.c";
-      sha256 = "sha256-k2zTx35tAlsFHym83bZGoWXRomwFV9xT3r2fzr3Zvbk=";
-    })
-    (fetchpatch {
-      name = "patch-libatalk_adouble_ad__open.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_adouble_ad__open.c";
-      sha256 = "sha256-uV4wwft2IH54+4k5YR+Gz/BpRZBanxX/Ukp8BkohInU=";
-    })
-    # https://bugs.freebsd.org/251203
-    (fetchpatch {
-      name = "patch-libatalk_vfs_extattr.c";
-      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_vfs_extattr.c";
-      sha256 = "sha256-lFWF0Qo8PJv7QKvnMn0Fc9Ruzb+FTEWgOMpxc789jWs=";
-    })
-  ];
-
-  postPatch = ''
-    # freeBSD patches are -p0
-    for i in $freeBSDPatches ; do
-      patch -p0 < $i
-    done
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -123,27 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-bdb=${db.dev}"
     "--with-ssl-dir=${openssl.dev}"
     "--with-lockfile=/run/lock/netatalk"
-    "--with-libevent=${libevent.dev}"
     "--localstatedir=/var/lib"
   ];
 
-  # Expose librpcsvc to the linker for afpd
-  # Fixes errors that showed up when closure-size was merged:
-  # afpd-nfsquota.o: In function `callaurpc':
-  # netatalk-3.1.7/etc/afpd/nfsquota.c:78: undefined reference to `xdr_getquota_args'
-  # netatalk-3.1.7/etc/afpd/nfsquota.c:78: undefined reference to `xdr_getquota_rslt'
-  postConfigure = ''
-    ${ed}/bin/ed -v etc/afpd/Makefile << EOF
-    /^afpd_LDADD
-    /am__append_2
-    a
-      ${libtirpc}/lib/libtirpc.so \\
-    .
-    w
-    EOF
-  '';
-
   postInstall = ''
+    sed -i -e "s%/usr/bin/env python%${python3}/bin/python3%" $out/bin/afpstats
     buildPythonPath ${python3.pkgs.dbus-python}
     patchPythonScript $out/bin/afpstats
   '';
