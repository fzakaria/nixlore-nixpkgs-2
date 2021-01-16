From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.100 -> 4.108
Date: Sat, 16 Jan 2021 03:13:12 +0000
Message-ID: <109249.c761302477@nixpkgs.nixlore.dev>
In-Reply-To: <109249@nixpkgs.nixlore.dev>
References: <109249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109249#issuecomment-761302477
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yangm2 Thanks again for the PR! I was curious as to why it was failing, and it was because both `src/flexfix` and `src/vlcovgen`, which were python scripts, had `/usr/env/python` as part of their shebang, and obviously this isn't allowed in Nix scripts. The `vlcovgen` one in particular had me confused; I had to build with `-j1` in order to figure it out so the build log came out correctly.

The fix was pretty simple:

```
  postPatch = ''
    patchShebangs src/vlcovgen src/flexfix
  '';
```

It also turns out `python3` is only needed at build time, so it can be put into `nativeBuildInputs`.

I've gone ahead and committed these changes as part of c7ebdc8123d4765d3543a9345cb448ada81eac6d, and pushed them to `master`, with appropriate attribution &mdash; you're still the commit author, with a small `Co-authored-by` line for myself. So I think this can be closed. Thanks!
