From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 10 Sep 2023 16:17:49 +0000
Message-ID: <225513.c1712853687@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1712853687
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the delayed reply on this. Yes, this approach does work, thanks!  

I spent a little time trying to see if there was an established conventional way of toggling opengl support for a package on in `nixpkgs` (maybe a `openglSupport = true;` argument?), but I didn't see a clear consistent approach.  It seems more typical to just unconditionally add the driver to `LD_LIBRARY_PATH`.  In that poking around I also came across [add-opengl-runpath](https://github.com/NixOS/nixpkgs/tree/48b8ce5925a2ef186cf24ac2a80c2644dd41837f/pkgs/build-support/add-opengl-runpath), which looks like it could add opengl support at post-fixup phase via patchelf and leave `LD_LIBRARY_PATH` unchanged.  

Overall, although `makeWrapperArgs` is obviously a very universal/flexible way to fix this as well as many other potential tweaks, I also think it may be worth adding support for making openGL work in this common case which doesn't require users to know about `makeWrapper` or how the (impure) opengl driver paths on `nixos` work. Probably a `openglSuport = true;` argument would work best in my opinion.  I'm not sure what the tradeoffs are between prefixing LD_LIBRARY_PATH, or patchelf'ing the final Julia binary with `add-opengl-runpath` as the implementation. I'm interested to hear what you think.

As a very minor nit - I think the function of this `makeWrapperArgs` (which to be fair, should have been apparent to me from the name) would have been more obvious if it was on added on it's own line of `makeWrapper` args. As it is currently written I scanned past it without fully reading it since it seems associated with the python version being passed into `makeWrapper`, when really it is it's own thing.
