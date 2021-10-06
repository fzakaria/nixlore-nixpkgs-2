From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: avoid sorting on store paths (fix CA stability)
Date: Wed, 06 Oct 2021 07:51:15 +0000
Message-ID: <140619.c935683460@nixpkgs.nixlore.dev>
In-Reply-To: <140619@nixpkgs.nixlore.dev>
References: <140619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140619#issuecomment-935683460
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I did not take performance change into account assuming sorting by `pname` should not be heavyweight.  Looks like it's now ~50% slower. I'll have a look.

Here is my naive benchmark to build a single texlive package out of all available packages:

```
# before
$ time nix-instantiate -E 'with import ./. {}; let ps = lib.filterAttrs (n: v: lib.isAttrs v && lib.hasAttr "pkgs" v) texlive; in texlive.combine ps'

real    0m2,206s
user    0m1,776s
sys     0m0,291s

# after
$ time nix-instantiate -E 'with import ./. {}; let ps = lib.filterAttrs (n: v: lib.isAttrs v && lib.hasAttr "pkgs" v) texlive; in texlive.combine ps'

real    0m3,151s
user    0m2,877s
sys     0m0,306s
```
