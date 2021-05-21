From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] firefox: take LLVM tools from buildStdenv
Date: Fri, 21 May 2021 22:42:45 +0000
Message-ID: <123886.c846296777@nixpkgs.nixlore.dev>
In-Reply-To: <123886@nixpkgs.nixlore.dev>
References: <123886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123886#issuecomment-846296777
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly relevant to this PR but for what it is worth, the `buildStdenv` abstraction exists because Firefox used to be built with GCC (and still can be if you disable LTO). Considering upstream only has CI testing on LLVM it would be best if we could move forward to removing that abstraction and just always have Firefox built with the LLVM `stdenv`. LTO or not.

> Since we are using the correct binutils actually, we should probably just set AR=llvm-ar etc. since they are correctly added to PATH…

I am not so sure if the conditional `makeFlags` behind `ltoSupport` are still needed or if Mozilla has fixed their build system to resolve them. I have not tested it but you likely can just remove them entirely and Firefox should still build. Which I am in favor of to make the Nix expression more concise.
