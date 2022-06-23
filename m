From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrappers should unconditionally provide target prefixed tools ${target}-gcc to shadow unwrapped bianries.
Date: Thu, 23 Jun 2022 21:38:48 +0000
Message-ID: <178802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178802
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the unwrapped binary leak in when built `enchant1` with `config.configurePlatformsByDefault = true;` (pass `--host=` for native builds). There linkage fails because `CC=x86_64-unknown-linux-gnu-gcc` points to unwrapped binary:

```
$ ls /nix/store/5k57n0irf29smr12ib721dzh2ffqwlp6-gcc-wrapper-13.0.0/bin
as  c++  cc  cpp  g++  gcc  ld  ld.bfd  ld.gold  strip
$ ls /nix/store/fzwli194jbp7dv9s874sd6pn318q6h3c-gcc-13.0.0/bin
c++  g++  gcc-ar  gcc-ranlib  gcov-dump  lto-dump                      x86_64-unknown-linux-gnu-g++  x86_64-unknown-linux-gnu-gcc-13.0.0  x86_64-unknown-linux-gnu-gcc-nm
cpp  gcc  gcc-nm  gcov        gcov-tool  x86_64-unknown-linux-gnu-c++  x86_64-unknown-linux-gnu-gcc  x86_64-unknown-linux-gnu-gcc-ar      x86_64-unknown-linux-gnu-gcc-ranlib
```

`--host=${target}` effectively flips CC from `gcc-wrapper` to `gcc`. I'm surprised there is that little breakage. I'd say `gcc-wrapper` should always provide both `gcc` (& co) and `${target}-gcc` (& co).

Proposal: install `${target}-gcc` for native wrappers along with `gcc`.

Optionally we can disable unprefixed tools as suggested by the TODO: https://github.com/NixOS/nixpkgs/blob/7b185e04a9644caf263d1bd4a166062b0258f821/pkgs/build-support/cc-wrapper/default.nix#L37-L40. But that will surely be a big breaking change. Better guard it under a flag initially.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178802
