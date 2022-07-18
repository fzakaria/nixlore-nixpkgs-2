From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: fix crashes by disabling pcre2 jit
Date: Mon, 18 Jul 2022 09:00:26 +0000
Message-ID: <181908.c1186944191@nixpkgs.nixlore.dev>
In-Reply-To: <181908@nixpkgs.nixlore.dev>
References: <181908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181908#issuecomment-1186944191
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm always worried to see forking of a frequently used shared library. It has a chance to cause symbol collision:  https://trofi.github.io/posts/248-how-do-shared-library-collisions-break.html

I wonder if disabling `jemalloc` (has a chance to conflict with pcre2's jit malloc) or switching to `pcre1` would be safer to do until `rspamd` is fixed. Both `pcre` and `pcre2` already get loaded in via multiple paths:

```
$ nix-build -A rspamd
$ lddtree -a ./result/bin/rspamd | fgrep pcre
            libpcre.so.1 => /nix/store/x773khw8rdwwa1pjaw2gdxmghmw08n34-pcre-8.45/lib/libpcre.so.1
        libpcre2-8.so.0 => /nix/store/hzxgmfrn5niii8pvaxf4za2k59jbhlj6-pcre2-10.40/lib/libpcre2-8.so.0
                libpcre.so.1 => /nix/store/x773khw8rdwwa1pjaw2gdxmghmw08n34-pcre-8.45/lib/libpcre.so.1
            libpcre2-8.so.0 => /nix/store/hzxgmfrn5niii8pvaxf4za2k59jbhlj6-pcre2-10.40/lib/libpcre2-8.so.0
                libpcre.so.1 => /nix/store/x773khw8rdwwa1pjaw2gdxmghmw08n34-pcre-8.45/lib/libpcre.so.1
            libpcre.so.1 => /nix/store/x773khw8rdwwa1pjaw2gdxmghmw08n34-pcre-8.45/lib/libpcre.so.1
        libpcre2-8.so.0 => /nix/store/hzxgmfrn5niii8pvaxf4za2k59jbhlj6-pcre2-10.40/lib/libpcre2-8.so.0
    libpcre2-8.so.0 => /nix/store/hzxgmfrn5niii8pvaxf4za2k59jbhlj6-pcre2-10.40/lib/libpcre2-8.so.0
            libpcre.so.1 => /nix/store/x773khw8rdwwa1pjaw2gdxmghmw08n34-pcre-8.45/lib/libpcre.so.1
        libpcre.so.1 => /nix/store/x773khw8rdwwa1pjaw2gdxmghmw08n34-pcre-8.45/lib/libpcre.so.1
```
