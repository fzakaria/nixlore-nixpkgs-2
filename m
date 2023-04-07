From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: symbol lookup error for FT_Get_Transform on guix
Date: Fri, 07 Apr 2023 21:27:15 +0000
Message-ID: <225133.c1500661093@nixpkgs.nixlore.dev>
In-Reply-To: <225133@nixpkgs.nixlore.dev>
References: <225133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225133#issuecomment-1500661093
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you see locally the symbol exported from `freetype`? Looking locally at the hydra cache I do see it:

```
$ lddtree /nix/store/0zcwhj24c06a6wjp8r4ry4k0rvkzyrib-harfbuzz-7.0.1/lib/libharfbuzz.so.0 |& fgrep freetype
    libfreetype.so.6 => /nix/store/rj3p4qccj2mkr95wdri7glh3j0xfjjhr-freetype-2.13.0/lib/libfreetype.so.6
```

```
$ nm -D /nix/store/rj3p4qccj2mkr95wdri7glh3j0xfjjhr-freetype-2.13.0/lib/libfreetype.so.6 |& fgrep FT_Get_Transform
00000000000116e0 T FT_Get_Transform
```

If you want to check on how exactly library and symbol resolution works you cah use `LD_DEBUG=all` as:

```
$ LD_DEBUG=all qemu-system-x86_64
...
```

For me it binds as:

```
$ LD_DEBUG=all qemu-system-x86_64 |& fgrep FT_Get_Transform
...
   3324301:     binding file /nix/store/0zcwhj24c06a6wjp8r4ry4k0rvkzyrib-harfbuzz-7.0.1/lib/libharfbuzz.so.0 [0] to /nix/store/rj3p4qccj2mkr95wdri7glh3j0xfjjhr-freetype-2.13.0/lib/libfreetype.so.6 [0]: normal symbol `FT_Get_Transform'
```
