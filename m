From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 18:16:46 +0000
Message-ID: <169148.c1101625323@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101625323
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> RE: `cudatoolkit/versions.toml`
> 
> Ok, actually tensorflow and jaxlib are still pinned to `cudaPackages_11_2` and override `cudnn` to `cudnn_8_1_1`, so they're all pulling in `gcc9`. Idk about unpinning tensorflow, but I'm pretty sure we should be safe to switch jaxlib to the default cuda packages

That's a good point. I think we should unpin jax from needing to use the same versions as TF. This seemed like a good idea at the time (I advocated for it), but it's proven to be a PITA since then. TF's version constraints are just so outdated. @ndl would you be opposed?

> Can't reproduce, no build failure on my end.

@fabianhjr I suspect that this was caused by the GCC bump, but I'm not 100% certain yet. I'm currently bisecting a different failure, but once that's done I'll try to debug this further!
