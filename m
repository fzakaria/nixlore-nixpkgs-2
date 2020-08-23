From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 23 Aug 2020 17:20:36 +0000
Message-ID: <92708.c678800667@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-678800667
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've got it working for macos in my branch https://github.com/risicle/nixpkgs/tree/ris-freeimage-unbundled-darwin-fix

Looking at it all now, having this stack of patches, a `prePatch` phase, a `postPatch` phase, a `preBuild` phase, a `postBuild` phase, it's all starting to look like a complex fragile mess and I'd be really tempted to make the unbundling patch our own because it would allow us to eliminate many of the other things the various phases are trying to do (e.g. the `makeFlagsArray` trick can be eliminated).

I also realised that there is a slight possibility of breakage of downstream applications that are using the static library. Any such applications will be expecting the static lib to have all necessary code bundled, and won't expect to have to link with e.g. `libpng`. Don't think there's anything we can do about this though.
