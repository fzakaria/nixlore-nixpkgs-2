From: "kubek2k" <kubek2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: fix when x11 is disabled
Date: Wed, 17 Mar 2021 18:19:20 +0000
Message-ID: <116299.c801306302@nixpkgs.nixlore.dev>
In-Reply-To: <116299@nixpkgs.nixlore.dev>
References: <116299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116299#issuecomment-801306302
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar works like a charm - closing in favor of https://github.com/NixOS/nixpkgs/pull/116347. 
Note for anyone wanting this to work without X11 - the keys is to also use non-X11 `cairo`: 
```
pango.override { x11Support = false; cairo = cairo.override { x11Support = false; }; }
```

```
bash-4.4# nix-store -qR $(nix-build -E 'with (import /nixpkgs {}) ; pango.override { x11Support = false; cairo = cairo.override { x11Support = false; }; }')
/nix/store/v2avc9rsmrjry50ivm52glhc4rj5ppsv-dejavu-fonts-minimal-2.37
/nix/store/0c8qm5kv55jr2cza5an1vfv7gi7yq8j8-fontconfig-2.13.92
/nix/store/a8sjzh4lyd9fakbsvbi7gmpnfyasj7hy-libunistring-0.9.10
/nix/store/am4r5prrmr0ydz3ksrn31wra293vsnz4-libidn2-2.3.0
/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37
/nix/store/0cybwb4bqil654x46nnbhfg26lni4h5c-bzip2-1.0.6.0.1
/nix/store/1srmyg1a8cxqwd0hd24rj6kw4lqd61yq-zlib-1.2.11
/nix/store/4clrialdn6i2w6gdsrbpy76qvgdq20vl-pcre-8.44
/nix/store/6hcqnys5sii21xi821f8yg7mvj7cx5dl-util-linux-2.36.1
/nix/store/b7ms1xiy6m51xkw6qk1z0qwhxgnwplkv-libffi-3.3
/nix/store/wm8aiqpj09xlw1h7cqgsiv0m96qn1mww-libselinux-3.0
/nix/store/0dvdaqxzvm3qasifkrfcqykckgh7abwz-glib-2.66.4
/nix/store/68fzwlgvpg00zq8w4n6dg8bmcwyh91ls-libpng-apng-1.6.37
/nix/store/fw7djzcdfnwggfg9d4lq016vbb521z93-freetype-2.10.4
/nix/store/rk30zwdai5ch2as0yqk36jliinxabb1v-expat-2.2.10
/nix/store/1aw2hxixwa9d1bsnfirpngc32khd8y6s-fontconfig-2.13.92-lib
/nix/store/26j95559973ymp25z5x7jy8mbwjmjpqr-libdatrie-2019-12-20-lib
/nix/store/8ksz4gml5094f8xmvzdrhdnpz977m4ng-pixman-0.38.4
/nix/store/8zfgyg92k764sgbyk102ckiq0h7096ai-cairo-1.16.0
/nix/store/bw867a9n20b7hgfxmzzfh4qf5fkh130k-fribidi-1.0.10
/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib
/nix/store/v65zx8a7snnm14ghmmhqswyxl9ybnyzr-graphite2-1.3.14
/nix/store/hz3p6d5qnj3xq5m3bvprp7ylfjs411ns-harfbuzz-2.7.4
/nix/store/nqxgzzy2qq1v7jyihvasc026nf9myr5j-libthai-0.1.28
/nix/store/4qq9h5kbbqdwwmzh3cmwv3b14imw311g-pango-1.48.3
/nix/store/9yka13ffyc7sd14q8kx5dmvyf2595znx-pango-1.48.3-bin```
