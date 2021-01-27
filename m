From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Wed, 27 Jan 2021 06:33:49 +0000
Message-ID: <109094.c768067312@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-768067312
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think our rust infrastructure should be cross-compile ready. I don't know about writers but a fix should not be that complicated. Otherwise just switching to `buildRustPackage` would be the easy fix.
> 
> Hm, I guess I had a wrong commit up when I last tried, yesterday, as it failed to build relatively early. Trying fresh, and the `writeRust` writer currently doesn't work, but `manix` cross-compiled fine. So there's some work to do yet, but nothing too concerning as our Rust ecosystem itself proves to be able to manage.
> 
> We don't yet have a job in Hydra to look at to guesstimate whether Rust cross-compilation through `pkgsCross` is consistently working well or not.
> 
> Note that the concern is still present: we shouldn't add dependencies (any!) to the base system unless cross-compilation for them is figured out.
> 
> Sorry to for the noise right here.

Yeah, this is up to people interested in cross-compilation and not in the scope of this PR. Right now it is too much of a burden to ask contributors to test cross-compilation like this one if it the majority of dependencies to cross-compile NixOS are not cached by hydra.
