From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Thu, 29 Dec 2022 11:30:51 +0000
Message-ID: <205954.c1367255800@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1367255800
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's interesting, which nixpkgs channel are you on?
> 
> I'm running nixos-unstable (probably a week or two out of date), but I built and ran insync-v3 from your PR branch, and also tried rebasing it onto master.
> 
> (edit: formatting oops)

fwiw, mine looks like:

```
$ ldd result/lib/insync/PySide2/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so 
ldd: warning: you do not have execution permission for `result/lib/insync/PySide2/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so'
	linux-vdso.so.1 (0x00007fff22bfd000)
	libQt5Gui.so.5 => /nix/store/9lcgwnc70f4wj1czklczql7akwcv24mi-qtbase-5.15.7/lib/libQt5Gui.so.5 (0x00007ff2ffd90000)
	libQt5DBus.so.5 => /nix/store/9lcgwnc70f4wj1czklczql7akwcv24mi-qtbase-5.15.7/lib/libQt5DBus.so.5 (0x00007ff30067d000)
	libQt5Core.so.5 => /nix/store/9lcgwnc70f4wj1czklczql7akwcv24mi-qtbase-5.15.7/lib/libQt5Core.so.5 (0x00007ff2ff7e0000)
	libGL.so.1 => /nix/store/ykjcsxdh9c1w664g6v38d86gph8m6mq7-libglvnd-1.5.0/lib/libGL.so.1 (0x00007ff2ff752000)
	libpthread.so.0 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libpthread.so.0 (0x00007ff300678000)
	libstdc++.so.6 => /nix/store/wprxx5zkkk13hpj6k1v6qadjylh3vq9m-gcc-11.3.0-lib/lib/libstdc++.so.6 (0x00007ff2ff53c000)
	libm.so.6 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libm.so.6 (0x00007ff2ff45c000)
	libgcc_s.so.1 => /nix/store/wprxx5zkkk13hpj6k1v6qadjylh3vq9m-gcc-11.3.0-lib/lib/libgcc_s.so.1 (0x00007ff30065c000)
	libc.so.6 => /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6 (0x00007ff2ff253000)
	libpng16.so.16 => /nix/store/8gmgb7m65nafhhqksc71bsfykggsx2ps-libpng-apng-1.6.37/lib/libpng16.so.16 (0x00007ff2ff219000)
	libz.so.1 => /nix/store/zaflwh2nwzj1f0wngd7hqm3nvlf3yhsx-zlib-1.2.13/lib/libz.so.1 (0x00007ff30063c000)
	libharfbuzz.so.0 => /nix/store/9q6s2jbnaikjj7lhxpgy5zaz9biw68bz-harfbuzz-5.3.1/lib/libharfbuzz.so.0 (0x00007ff2ff111000)
	libdbus-1.so.3 => /nix/store/lyvgw6wxb61l2c1krpr2hzprd34cms4v-dbus-1.14.4-lib/lib/libdbus-1.so.3 (0x00007ff2ff0b9000)
	libicui18n.so.72 => /nix/store/wkmc51s1nyyic7ym9c44k57wk8aqlpp9-icu4c-72.1/lib/libicui18n.so.72 (0x00007ff2fed7a000)
	libicuuc.so.72 => /nix/store/wkmc51s1nyyic7ym9c44k57wk8aqlpp9-icu4c-72.1/lib/libicuuc.so.72 (0x00007ff2feb75000)
	libicudata.so.72 => /nix/store/wkmc51s1nyyic7ym9c44k57wk8aqlpp9-icu4c-72.1/lib/libicudata.so.72 (0x00007ff2fcda5000)
	libpcre2-16.so.0 => /nix/store/b33ikpmz4b1gd654v5s62phykmpd58fp-pcre2-10.40/lib/libpcre2-16.so.0 (0x00007ff2fcd15000)
	libzstd.so.1 => /nix/store/9vgv9wx5wf0311j8mxb8zkzc873mnicb-zstd-1.5.2/lib/libzstd.so.1 (0x00007ff2fcc51000)
	libgthread-2.0.so.0 => /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libgthread-2.0.so.0 (0x00007ff300635000)
	libglib-2.0.so.0 => /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0 (0x00007ff2fcb14000)
	/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib64/ld-linux-x86-64.so.2 (0x00007ff300711000)
	libGLX.so.0 => /nix/store/ykjcsxdh9c1w664g6v38d86gph8m6mq7-libglvnd-1.5.0/lib/libGLX.so.0 (0x00007ff2fcae0000)
	libX11.so.6 => /nix/store/3zk3527zglm18ykrvgjdhgz3a4zrfapr-libX11-1.8.1/lib/libX11.so.6 (0x00007ff2fc99b000)
	libXext.so.6 => /nix/store/z1zr4xyiaxvdkxc0f1a5cswkvgmix3dw-libXext-1.3.4/lib/libXext.so.6 (0x00007ff2fc986000)
	libGLdispatch.so.0 => /nix/store/ykjcsxdh9c1w664g6v38d86gph8m6mq7-libglvnd-1.5.0/lib/libGLdispatch.so.0 (0x00007ff2fc8ce000)
	libfreetype.so.6 => /nix/store/f1lgywhbb9frvkjkjkbgw2yp63hc462p-freetype-2.12.1/lib/libfreetype.so.6 (0x00007ff2fc806000)
	libgraphite2.so.3 => /nix/store/f0acn4l3g0yiavxjx4c68wad03ah67iq-graphite2-1.3.14/lib/libgraphite2.so.3 (0x00007ff2fc7de000)
	libsystemd.so.0 => /nix/store/iap1if4pm6h6sacydm344p38j182c189-systemd-minimal-252.1/lib/libsystemd.so.0 (0x00007ff2fc6f4000)
	libpcre2-8.so.0 => /nix/store/b33ikpmz4b1gd654v5s62phykmpd58fp-pcre2-10.40/lib/libpcre2-8.so.0 (0x00007ff2fc656000)
	libxcb.so.1 => /nix/store/6031yyvcgc64qm40s5vj7rblz7fwbvnj-libxcb-1.14/lib/libxcb.so.1 (0x00007ff2fc62b000)
	libbz2.so.1 => /nix/store/kxdyx0dqy8gpx8yp61wybn2dr1va0vn8-bzip2-1.0.8/lib/libbz2.so.1 (0x00007ff2fc618000)
	libcap.so.2 => /nix/store/9vfggw8qmvdxhb1yj9yf8crqndg5xc08-libcap-2.66-lib/lib/libcap.so.2 (0x00007ff300623000)
	libXau.so.6 => /nix/store/fh0ih93xv6ifvgidjknydvc950mlch3r-libXau-1.0.9/lib/libXau.so.6 (0x00007ff2fc611000)
	libXdmcp.so.6 => /nix/store/iwb5zaid6mxkivhl5p0xykgmsdj0mzjv-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007ff2fc609000)

$ nix-build $PWD -A insync-v3
/nix/store/xch0pgrcpmzs4pvx2iabd603hg8xmpp8-insync-3.8.4.50481
```

But I guess we should trust reproduciable builds...
