From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrappers should unconditionally provide target prefixed tools ${target}-gcc to shadow unwrapped bianries.
Date: Sat, 16 Jul 2022 08:44:24 +0000
Message-ID: <178802.c1186122579@nixpkgs.nixlore.dev>
In-Reply-To: <178802@nixpkgs.nixlore.dev>
References: <178802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178802#issuecomment-1186122579
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll ignore `binutils-wrappers` for now.

here our current sets of files typically present in various packages and their wrappers (picking a simple example):

```
$ nix-shell --pure -A lv

# unwraped binutils tools:
$$ ls /nix/store/f0rrfmf8kh5bsiql5bbq7m4h3xgihpnx-binutils-2.38/bin/
addr2line  ar  as  c++filt  dwp  elfedit  gprof  ld  ld.bfd  ld.gold  nm  objcopy  objdump  ranlib  readelf  size  strings  strip

# wrapped binutils tools (not normally used directly)
$$ ls /nix/store/5fly14l1fc49v395rn2jcp8aq6ndcb5v-binutils-wrapper-2.38/bin
as  ld  ld.bfd  ld.gold  strip

# unwrapped gcc tools:
$$ /nix/store/zs6hnk47hcrrcrd885d66xmhlvp05jxm-gcc-11.3.0/bin
c++  g++  gcc-ar  gcc-ranlib  gcov-dump  lto-dump                      x86_64-unknown-linux-gnu-g++  x86_64-unknown-linux-gnu-gcc-11.3.0  x86_64-unknown-linux-gnu-gcc-nm
cpp  gcc  gcc-nm  gcov        gcov-tool  x86_64-unknown-linux-gnu-c++  x86_64-unknown-linux-gnu-gcc  x86_64-unknown-linux-gnu-gcc-ar      x86_64-unknown-linux-gnu-gcc-ranlib

# wrapped gcc tools:
$$ ls /nix/store/d7d0ccp06rblhwk9sqnqn4lynijbjgv6-gcc-wrapper-11.3.0/bin
as  c++  cc  cpp  g++  gcc  ld  ld.bfd  ld.gold  strip
```

For simplest cases we can wrap not just `${tool}`, but also check if `${target}-${tool}` is present and wrap that.
