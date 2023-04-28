From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Fri, 28 Apr 2023 11:26:44 +0000
Message-ID: <228714.c1527422216@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1527422216
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on `linux` (and I think on `darwin` as well) we will need to add `pcre2` to allowed references (or substitute from `pcre`?). Otherwise `stdenv` fails to build as:

```
$ nix build --no-link -f. stdenv
error: output '/nix/store/jy1wr873b4ib5gplrg3118z8gjs2bpa1-stdenv-linux' is not allowed to refer to the following paths:
         /nix/store/grd3jawsc8xchi0zg92k91m1n5piasbj-pcre2-10.42
```
