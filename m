From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Wed, 04 Oct 2023 11:20:46 +0000
Message-ID: <258856.c1746670562@nixpkgs.nixlore.dev>
In-Reply-To: <258856@nixpkgs.nixlore.dev>
References: <258856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258856#issuecomment-1746670562
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might be able to avoid this by using `fetchurlBoot` and the cgit url for the single-file patch (it's nice that cgit offers this!)

I see, so `fetchurlBoot` is a way to break this chicken and egg problem.
Actually this one got me quite confused. When I used `super.fetchpatch` this apparently called the bare-bones `boot` function which failed with a weird message about:
```
fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'
```

This error message should probably get improved in the lines of "you are using the minimalistic version of `fetchurl`, make sure to use the real one like this..."

That's why I ended up with:
```
let fetchpatch = (import super.path { }).fetchpatch; in
```
which is quite ugly.

> We can't do this in nixpkgs either though, because the patches that cgit spits out aren't guaranteed to be bit-for-bit identical when you upgrade cgit -- things like header formatting and whitespace often change.

Oh didn't know that. So if they upgrade cgit build might break because hash will be different. But doesn't `fetchpatch` already use `filterdiff` to "normalize" the patch? And hash is then based on that output, meaning any whitespace changes of the cgit output shouldn't matter. But OTOH I can understand that having the patch locally is much easier indeed.

> PS, you can drop the rec keyword.

Ah yeah, thx.
