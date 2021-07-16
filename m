From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Fri, 16 Jul 2021 09:25:43 +0000
Message-ID: <129606.c881307871@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881307871
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * [[penguinx]](https://hydra.nixos.org/build/147728188) [pkgsMusl.haskell.compiler.integer-simple](https://hydra.nixos.org/eval/1685837?filter=pkgsMusl.haskell.compiler.integer-simple.ghc8104) @nh2 @sternenseemann

~~IMO, there is no need to, there is no strong promise that stuff in `pkgsMusl` works and it fails quite quickly.~~

>   * the `haskell-writers` test on darwin: https://hydra.nixos.org/build/147768475 @sternenseemann.  The logs are basically empty for this, so I'm not sure what could be going on here.  This is causing mergeable https://hydra.nixos.org/build/147768479 to fail. (Maybe for this it is more appropriate just removing it from our `haskell-updates` jobset.)

It's an odd one to be sure. Seems like the binaries produced by the writer are killed with `SIGKILL` upon startup on macOS for some reason I haven't been able to pinpoint yet. I guess we can remove the darwin job from mergeable if you want, but please do not mark it as broken.

Also this is quite serious and I would appreciate if someone more familiar with darwin could have a look at that.
