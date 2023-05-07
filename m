From: "heinwol" <heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clipboard-jh package: Opening libcbx11.so to look for setX11Clipboard failed, aborting operation
Date: Sun, 07 May 2023 08:54:08 +0000
Message-ID: <229659.c1537362100@nixpkgs.nixlore.dev>
In-Reply-To: <229659@nixpkgs.nixlore.dev>
References: <229659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229659#issuecomment-1537362100
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not proficient at compiling and building software at all, but maybe what I paste below will make sense.

```console
$ readelf -d result/bin/cb | rg PATH
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/0z5kcds7b6qmm373s3b5w9ykvqbgw87i-glibc-2.37-8/lib:/nix/store/vaxgqbm6h3zvhpgk9xqqk97hqjp9gzvs-gcc-12.2.0-lib/lib]
```

So, it seems like the required libraries are missing from runtime path of `cb`?

And here's another interesting line which I found in nix logs (during the install phase):
```log
Clipboard> -- Set runtime path of "/nix/store/rk6w6qagw773hjz4ibbzzi5z1l0yh4nf-Clipboard-0.7.0/bin/cb" to "/nix/store/rk6w6qagw773hjz4ibbzzi5z1l0yh4nf-Clipboard-0.7.0//nix/store/rk6w6qagw773hjz4ibbzzi5z1l0yh4nf-Clipboard-0.7.0/lib"
```

The rhs path seems broken to me.

Maybe I should add the full log?
