From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Tue, 22 Nov 2022 01:03:10 +0000
Message-ID: <195606.c1322861202@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1322861202
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some historical facts on crystal versions, llvm and nuances.

The github binaries for crystal 1.2.x were the first ones to be universal binaries for darwin. The can be used to build the compiler in aarch64-darwin without the need of rosetta. I believe was llvm 11 the minimum to build a aarch64-darwin compiler also due to some fixes there.

When crystal 1.2 was released it was tempting to use it to build crystal 1.2 itself and not wait for a 1.3 release in order to use crystal 1.2 to build it. So we used the same version of the released compiler in this case. That's "fine", nothing terrible should happen, but it opens the question of why not do it always. 🤷 

With this facts probably we need at least Crystal 1.2 or newer github binaries to build any crystal version >= 1.3. I'm not sure how crystal 1.0 would work in the context of aarch64-darwin unless rosetta is used.

- LLVM 14 support was added in Crystal 1.4
- LLVM 13 support was added in Crystal 1.2.1
- LLVM 11 is needed for aarch64-darwin as stated before, and it should be fine to use it for simplicity
