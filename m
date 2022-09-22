From: "staticfloat" <staticfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Thu, 22 Sep 2022 17:33:46 +0000
Message-ID: <191926.c1255339732@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1255339732
X-GitHub-Login: staticfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Correction**: This is incorrect, see [Valentin's comment](https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1257186742) below.

**Original Post**
These days our compiler engineers have put a lot of work in to upstream LLVM patches, so we actually don't carry that many for 1.8.1.  You can see what patches Julia uses on its dependencies for a particular version by looking here: https://github.com/JuliaLang/julia/tree/v1.8.1/deps/patches and switching tag name to the version you're interested in.  As a point of reference, [the 1.6.7 release has a boatload of LLVM patches](https://github.com/JuliaLang/julia/tree/v1.6.7/deps/patches).  Of course, we hope to continue to upstream patches in a timely manner, but we can't exactly guarantee it, since we don't control LLVM.  That being said, since Julia is only growing in influence, it's getting easier for our patches to get merged, so I would cautiously approve of shipping a vanilla LLVM, but with the understanding that if something is mysteriously broken, they should check with the official binaries to see if the problem is the different LLVM verison.

For v1.8, it looks to me like the only thing most likely broken is backtraces.  I don't know precisely which platforms this will impact the most, but it's likely that it's an uneven effect across platforms.
