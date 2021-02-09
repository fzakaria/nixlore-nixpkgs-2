From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Tue, 09 Feb 2021 12:20:23 +0000
Message-ID: <112031.c775897974@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-775897974
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a try with unstable, result is more interesting:
```
vainfo
libva info: VA-API version 1.8.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva error: dlopen of /run/opengl-driver/lib/dri/iHD_drv_video.so failed: /nix/store/q53f5birhik4dxg3q3r2g5f324n7r5mc-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/librt.so.1)
libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
libva info: va_openDriver() returns -1
libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
libva error: /run/opengl-driver/lib/dri/i965_drv_video.so has no function __vaDriverInit_1_0
libva info: Trying to open /usr/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib32/dri/i965_drv_video.so
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit

ldd `which  nix-env`
	linux-vdso.so.1 (0x00007ffdd6be9000)
	libsodium.so.23 => /nix/store/szyr22j2sm1w72fq08475mjf9hcrnygq-libsodium-1.0.18/lib/libsodium.so.23 (0x00007f36d5084000)
	libeditline.so.1 => /nix/store/0q1caxf8gwa12r48ajhglpxdjj4f61rx-editline-1.17.0/lib/libeditline.so.1 (0x00007f36d5078000)
	libboost_context.so.1.69.0 => /nix/store/n2vhjzl4ima2mlaxif4qgx5rqmih90w6-nix-2.3.10/lib/libboost_context.so.1.69.0 (0x00007f36d5072000)
	libboost_thread.so.1.69.0 => /nix/store/n2vhjzl4ima2mlaxif4qgx5rqmih90w6-nix-2.3.10/lib/libboost_thread.so.1.69.0 (0x00007f36d5049000)
	libboost_system.so.1.69.0 => /nix/store/n2vhjzl4ima2mlaxif4qgx5rqmih90w6-nix-2.3.10/lib/libboost_system.so.1.69.0 (0x00007f36d5044000)
	libnixexpr.so => /nix/store/n2vhjzl4ima2mlaxif4qgx5rqmih90w6-nix-2.3.10/lib/libnixexpr.so (0x00007f36d4ee8000)
	libgc.so.1 => /nix/store/fi14sgcydndl9r1hds0xpr41qhvvsb3h-boehm-gc-8.0.4/lib/libgc.so.1 (0x00007f36d4c64000)
	libnixmain.so => /nix/store/n2vhjzl4ima2mlaxif4qgx5rqmih90w6-nix-2.3.10/lib/libnixmain.so (0x00007f36d4c2d000)
	libnixstore.so => /nix/store/n2vhjzl4ima2mlaxif4qgx5rqmih90w6-nix-2.3.10/lib/libnixstore.so (0x00007f36d49b8000)
	libnixutil.so => /nix/store/n2vhjzl4ima2mlaxif4qgx5rqmih90w6-nix-2.3.10/lib/libnixutil.so (0x00007f36d48fb000)
	libstdc++.so.6 => /nix/store/sipmc4wnbcws4vahqlf5i06zz7xgnp23-gcc-10.2.0-lib/lib/libstdc++.so.6 (0x00007f36d4726000)
	libm.so.6 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libm.so.6 (0x00007f36d45e1000)
	libgcc_s.so.1 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libgcc_s.so.1 (0x00007f36d45c7000)
	libpthread.so.0 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libpthread.so.0 (0x00007f36d45a6000)
	libc.so.6 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libc.so.6 (0x00007f36d43e5000)
	/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/ld-linux-x86-64.so.2 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib64/ld-linux-x86-64.so.2 (0x00007f36d50e2000)
	librt.so.1 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/librt.so.1 (0x00007f36d43da000)
	libdl.so.2 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libdl.so.2 (0x00007f36d43d3000)
	libcrypto.so.1.1 => /nix/store/wmhdjm0x0n4ffqh908gkhah3zr1d29fd-openssl-1.1.1i/lib/libcrypto.so.1.1 (0x00007f36d40e6000)
	libsqlite3.so.0 => /nix/store/n129jkfr58qkiaxjpdr9lfrdybv566h7-sqlite-3.34.1/lib/libsqlite3.so.0 (0x00007f36d3fa9000)
	libbz2.so.1 => /nix/store/hc96d6rsfcbagxzbn8xwsm32bzizsj69-bzip2-1.0.6.0.1/lib/libbz2.so.1 (0x00007f36d3f94000)
	libcurl.so.4 => /nix/store/8lcn3c67m0y70qpg7i2fil5m5jsi679q-curl-7.74.0/lib/libcurl.so.4 (0x00007f36d3efa000)
	libaws-cpp-sdk-transfer.so => /nix/store/gvnc4619qm1229lh4s4a4bx0k026mjkw-aws-sdk-cpp-1.8.121/lib/libaws-cpp-sdk-transfer.so (0x00007f36d3ec4000)
	libaws-cpp-sdk-s3.so => /nix/store/gvnc4619qm1229lh4s4a4bx0k026mjkw-aws-sdk-cpp-1.8.121/lib/libaws-cpp-sdk-s3.so (0x00007f36d3c05000)
	libaws-cpp-sdk-core.so => /nix/store/gvnc4619qm1229lh4s4a4bx0k026mjkw-aws-sdk-cpp-1.8.121/lib/libaws-cpp-sdk-core.so (0x00007f36d3aea000)
	libseccomp.so.2 => /nix/store/qibfdf6bh7l0myah4xhsaggnqqaw4rvs-libseccomp-2.5.1-lib/lib/libseccomp.so.2 (0x00007f36d3ac5000)
	liblzma.so.5 => /nix/store/k5cw73whizqvsbvd3vmpbqys82l3m4kx-xz-5.2.5/lib/liblzma.so.5 (0x00007f36d3a9b000)
	libbrotlienc.so.1 => /nix/store/09833hvvmxjbv99bxrz4racw2i6b9v1v-brotli-1.0.9-lib/lib/libbrotlienc.so.1 (0x00007f36d39fb000)
	libbrotlidec.so.1 => /nix/store/09833hvvmxjbv99bxrz4racw2i6b9v1v-brotli-1.0.9-lib/lib/libbrotlidec.so.1 (0x00007f36d39ed000)
	libz.so.1 => /nix/store/lnjmyxgqq27dsmnc2sxwa7hn448bzc4k-zlib-1.2.11/lib/libz.so.1 (0x00007f36d39ce000)
	libnghttp2.so.14 => /nix/store/ch6789c4m78bzskgk0kirqy40syh1sic-nghttp2-1.41.0-lib/lib/libnghttp2.so.14 (0x00007f36d39a2000)
	libssh2.so.1 => /nix/store/hy43ggk1lfwz9sngd3yr8mgq983xz1lx-libssh2-1.9.0/lib/libssh2.so.1 (0x00007f36d3961000)
	libssl.so.1.1 => /nix/store/wmhdjm0x0n4ffqh908gkhah3zr1d29fd-openssl-1.1.1i/lib/libssl.so.1.1 (0x00007f36d38cb000)
	libgssapi_krb5.so.2 => /nix/store/kk4qf5d99x6kpcjhdlkki4yifzgmxmlm-libkrb5-1.18/lib/libgssapi_krb5.so.2 (0x00007f36d3878000)
	libkrb5.so.3 => /nix/store/kk4qf5d99x6kpcjhdlkki4yifzgmxmlm-libkrb5-1.18/lib/libkrb5.so.3 (0x00007f36d379c000)
	libk5crypto.so.3 => /nix/store/kk4qf5d99x6kpcjhdlkki4yifzgmxmlm-libkrb5-1.18/lib/libk5crypto.so.3 (0x00007f36d376c000)
	libcom_err.so.3 => /nix/store/kk4qf5d99x6kpcjhdlkki4yifzgmxmlm-libkrb5-1.18/lib/libcom_err.so.3 (0x00007f36d3766000)
	libaws-c-event-stream.so.1.0.0 => /nix/store/z2dccjj2jjivddydrm4d0l753m5hhxaw-aws-c-event-stream-0.2.6/lib/libaws-c-event-stream.so.1.0.0 (0x00007f36d374d000)
	libaws-c-io.so.1.0.0 => /nix/store/mppafk6r0inly053bfj2yp3vxyxskzf1-aws-c-io-0.7.1/lib/libaws-c-io.so.1.0.0 (0x00007f36d371c000)
	libs2n.so => /nix/store/lmdbdl337r6l377aj8v9k8sdnhyd8xqj-s2n-0.10.23/lib/libs2n.so (0x00007f36d3605000)
	libaws-c-cal.so.1.0.0 => /nix/store/2ldz9zraqq2crh4a3glrj75y3l3snw4f-aws-c-cal-0.4.5/lib/libaws-c-cal.so.1.0.0 (0x00007f36d35f7000)
	libaws-checksums.so.1.0.0 => /nix/store/5xa8inwx2b0gg20iqpw98w2ig73mfr5s-aws-checksums-0.1.10/lib/libaws-checksums.so.1.0.0 (0x00007f36d35e9000)
	libaws-c-common.so.1 => /nix/store/rwig2jsnxklyxb46bhvw1wzn9f55632q-aws-c-common-0.4.64/lib/libaws-c-common.so.1 (0x00007f36d35b5000)
	libbrotlicommon.so.1 => /nix/store/09833hvvmxjbv99bxrz4racw2i6b9v1v-brotli-1.0.9-lib/lib/libbrotlicommon.so.1 (0x00007f36d3590000)
	libkrb5support.so.0 => /nix/store/kk4qf5d99x6kpcjhdlkki4yifzgmxmlm-libkrb5-1.18/lib/libkrb5support.so.0 (0x00007f36d3580000)
	libkeyutils.so.1 => /nix/store/z5ai50bfi7raz4wsb0r6ijjm6mxlg266-keyutils-1.6.3-lib/lib/libkeyutils.so.1 (0x00007f36d3579000)
	libresolv.so.2 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libresolv.so.2 (0x00007f36d3561000)
	
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wa5xkjha3zxiqljnb2mp1ym9z4w07djp-bash-interactive-4.4-p23-dev
copying path '/nix/store/wa5xkjha3zxiqljnb2mp1ym9z4w07djp-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.13, NixOS, 21.03pre268835.8c8731330b5 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre268835.8c8731330b5"`
 - channels(alice): `"nixos-21.03pre268206.536fe36e23a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`	
```

It seems that in unstable postfix `_video.so` was fixed, but there are others issues. From the view of user can say that it lags 2x harder.
