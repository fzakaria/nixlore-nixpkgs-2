From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools in libidn2's closure
Date: Wed, 01 Jun 2022 09:15:25 +0000
Message-ID: <175693.c1143344162@nixpkgs.nixlore.dev>
In-Reply-To: <175693@nixpkgs.nixlore.dev>
References: <175693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175693#issuecomment-1143344162
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `netdata` itself retains too much of it's build closure (including likely redundant `libidn.dev`, `libidn.out`) as it persists `./configure` call as is:

```
$ strings /nix/store/vh5xn98669bndmximy8lgq5cvzr2c53y-netdata-1.34.1/bin/netdata | fgrep libidn
 '--disable-dependency-tracking' '--prefix=/nix/store/vh5xn98669bndmximy8lgq5cvzr2c53y-netdata-1.34.1' '--localstatedir=/var' '--sysconfdir=/etc' '--disable-ebpf' '--enable-cloud' '--with-aclk-ng' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/qzv0bjnwh6pfx8k9balps2zagjhccf5p-curl-7.83.1-dev/lib/pkgconfig:/nix/store/0j3088m6kpp24sb9wv4391xkn7xmlnf9-brotli-1.0.9-dev/lib/pkgconfig:/nix/store/hpmr9yb2xpfax0iras79r23hkwx1qghq-libkrb5-1.19.3-dev/lib/pkgconfig:/nix/store/dk2qbvhx9jac56f7jg3xv9rm3m22kdvf-nghttp2-1.47.0-dev/lib/pkgconfig:/nix/store/a8vs4ynvd3bkra7m59drlbzdc3ip77i9-libidn2-2.3.2-dev/lib/pkgconfig:/nix/store/ai66a14mnz4df6ryw9spic9lvj1rvgdq-openssl-1.1.1o-dev/lib/pkgconfig:/nix/store/x6p8mankj1bywgvy19bgah00l64pg1mv-libssh2-1.10.0-dev/lib/pkgconfig:/nix/store/36xafmi2kf4rq0k24j272mwc83n26qhb-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/mwqx74axg4za4kkyb8ycillkrkx0rp8k-zstd-1.5.2-dev/lib/pkgconfig:/nix/store/yp3l775jh4xnx9zn7jn7r4ilh46dp81i-protobuf-3.19.4/lib/pkgconfig:/nix/store/w4l0id9d71k0sw5miaha9vm8b5f0zhhl-libcap-2.63-dev/lib/pkgconfig:/nix/store/0mr9zy57zm01cpbqlacw5d56alhx2n1h-attr-2.5.1-dev/lib/pkgconfig:/nix/store/9kcvm3lcmjvmdylch1jg4fxng3x6lf3y-util-linux-minimal-2.37.4-dev/lib/pkgconfig:/nix/store/6p1zsvjy4vgm6m5lg8n8dqk0cfnsygvg-libuv-1.44.1/lib/pkgconfig:/nix/store/qbs73p01hv6k6w8xjcrhdrf49bwwc36s-lz4-1.9.3-dev/lib/pkgconfig:/nix/store/lpw8njxp6wj35qkan5ik7hh6jp5fs1ms-freeipmi-1.6.9/lib/pkgconfig:/nix/store/0j6dxrwdgj125xfah1qfncpbzbrcvpas-libmnl-1.0.5/lib/pkgconfig:/nix/store/5ly7si6ad4m5yg9f724yviwzqqwycqpx-libnetfilter_acct-1.0.3/lib/pkgconfig:/nix/store/7sq1shl9vx7n19skhivk9gpadv1brzd8-json-c-0.15-dev/lib/pkgconfig'
```
