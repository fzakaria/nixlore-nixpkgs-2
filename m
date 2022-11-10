From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu-2.1.2: build failure on aarch64-darwin, curses.h not found
Date: Thu, 10 Nov 2022 11:53:20 +0000
Message-ID: <200273.c1310172106@nixpkgs.nixlore.dev>
In-Reply-To: <200273@nixpkgs.nixlore.dev>
References: <200273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200273#issuecomment-1310172106
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the build failure down to a bunch of commits:

> There are only 'skip'ped commits left to test.
> The first bad commit could be any of:
> 7419a3a676e4e2deae7142297b7bb4d3bf362efd
> 05169bd4e41e715dd1ed6351b796f9820c896355
> 3dbb5dfa2971870e5095cb86f8c935d11ec34014
> 0856bf8144233a1209a3069179ce79d5e9f70781
> 9a71828f00f06e46a401ad4f4e8785cab04a75ca
> 3f3f318a6ba69e7d1453b02a5ed0c8ea1828c9ba
> 60abfb419a9ee58aa71bf28ce96735c843a0be10
> 1ea4a3bab629f62ce28730c41a415076bd8c99f0
> b409fdd3ce85d2759a2bb3f383b22f6d03bed248
> e1656e231c8352c56d8e78e916700ef98026a4c7
> e61c4306f1ab9ac61f38781d4241bbbb33a216bd
> 16a848885ebc8bdb02f0816df7c7d09d0457364a
> 6b836517dba469b8aea63c7317cd1ad3e4ae32f2
> 14adc91759c0566ae6be8c659c7c708a706cdf7e
> 1c93ab362bc9c2a9275d7d2dd0a6268be86e495a
> 2be1bcb3d2291d406a280d38860e42706e5bcf76
> 556884e3659bf284a6c223f005af0cb5e0095067
> 0f64ae72eae13bff1d1d5d8b50ea6932c172a1ef
> d65d8002c7fbca2144fce2480a65bec36768da9a
> 0b151fbe0388f03405acfb3b55bb30db12434675
> 37ae722e8867ca49569c7e99587e898a7487942d
> bb97e96c23a8831b765e8c7d1f2a8d6709394414
> f035fcf4f3f7d69191263e8e15afa468a0773ef9
> 49bdf1e727796e5dfdbb600614f7e01c90035878
> 8db2124b57ce5e577ee931fb0595488806ac5155
> 9a68f7419baa788f1475319a4070437bc97d0356
> c625d6771fb514693ff4c94a7ab7453d76b27b7f
> 2634e6bf6c08f1fc40e58615808f8f7f3ec55e7f
> 6a378e9c44064628234a1c783504f5a1ea833e11
> fef040afae46c0471820ecfd0b3657b52096f167
> We cannot bisect more!

The build of ncdu first fails at 6a378e9c44064628234a1c783504f5a1ea833e11, but transitively with a different reason: binutils-2.39 fails to build as a dependency. As a consequence, I told git bisect to skip all these commits where binutils does not build.
This binutils issue is fixed in fef040afae46c0471820ecfd0b3657b52096f167, but afterwards ncdu itself fails to build as described above.
Maybe @trofi as the author of these two commit might have an idea what's going on there?
