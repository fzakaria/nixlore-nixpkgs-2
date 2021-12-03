From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Fri, 03 Dec 2021 10:05:35 +0000
Message-ID: <140774.c985388083@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-985388083
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can upload the failed build directory of ormolu (a failing haskell package) being built on aarch64-darwin if that helps?

This is of limited use because it doesn't really tell you what is wrong *in the installed outputs*. I'd expect that the references get introduced in `fixupPhase` which is after installation… I guess you could grep for the value of `niv.bin.outPath` and `nix.out.outPath` in the build directory and see if it turns up something interesting.



[This nix feature](https://github.com/NixOS/nix/blob/800e6e819492d54db2e41e6f16362eb0bed0bd5c/src/libstore/build/local-derivation-goal.cc#L2173) would be useful right about now…
