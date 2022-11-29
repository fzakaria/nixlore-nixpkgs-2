From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 08:31:15 +0000
Message-ID: <202526.c1330264832@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1330264832
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Some more cpu features should be added: POPCNT, LAHF-SAHF, CMPXCHG16B...
> 
> I am not sure if this will change much because I think gcc is already implying that but I'll leave the definitive answer to people that know a lot more than me about compilers.
> 
> > Also, looks like we're still not actually setting `-march` with this, which we probably should do.
> 
> Do you think we need to set `nixpkgs.hostPlatform.gcc.march/mtune`?
> 
> Going to undraft to collect more feedback because most of the open questions I cannot comfortable answer.
> 
> From my local testing I so far only found some breakages in already brittle python packages with comments like `round to 4 digests because that works for aarch64-linux` and some strange interaction with znver3 but at this point I am sure I messed something in my hacky configuration up.

Setting march would be a good idea, because in that case you can just set: [-march=x86-64-v2](https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html)
