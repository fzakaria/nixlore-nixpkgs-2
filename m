From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 05 Sep 2020 19:30:07 +0000
Message-ID: <96005.c687652621@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-687652621
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes, its somewhat unfortunate that we don't have a canonical way to get the binary contained in a package.
> 
> That's ill-defined [...]

Yes it is, it would be a partial function at best. Still better than hard coding "${package}/bin/binary" as people do all over the place currently I think. But that discussion belongs somewhere else.


> > `{ packageName = "..."; binaryName = "..."; }`
> 
> I think I prefer the versatility of the function, which can do whatever it want in the end, rather than being forced into the scheme of `${package}/bin/${binary}` — what if a custom compressor from outside nixpkgs is used, or the desired package isn't at the top level of nixpkgs, or the compressor package has a nonstandard layout? (in decreasing order of likelihood :D )

Indeed your function is strictly more general. It should probably get some good commentary / docs though, otherwise I think it will be quite hard to use.

> what if a custom compressor from outside nixpkgs is used

^^ That part still won't work when cross compiling though (unless I misunderstood). If the user provided function does not take the binary from the provided `pkgs` argument, its value will not depend on whether `buildPackages` or `pkgs` is passed to it, so cross compiling will break. Should be ok when not doing cross though.

> I'll take a shot at implementing this (allowing both predefined compressors and a custom "escape hatch" function), as well as "merging" in the more sensible argument handling) in my PR sometime in the next few days, unless you have any objections/better ideas?

Sure, go ahead!
