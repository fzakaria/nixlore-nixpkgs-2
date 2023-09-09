From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sat, 09 Sep 2023 11:40:00 +0000
Message-ID: <238392.c1712491116@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1712491116
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @TheBrainScrambler I never attempted to upstream [mine](https://github.com/vs49688/nix-repo/tree/master/pkgs/xash3d-fwgs) for two reasons:
> > ```
> > 1. The licensing situation of Xash3d is uncertain.
> > ```
> 
> Just set the license to unfree, that's what I did. I also put a comment there pointing to the related issue.
> 

Fair. But iirc this means it won't be built by Hydra, which to me is one of the main benefits of upstreaming. I hate my poor laptop having to rebuild it after every nixpkgs update.

> > ```
> > 2. It depends of custom tarballs of game data I've extracted from Steam and put in a private cache.
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > That being said, I'm not sure I like the idea of having a per-game `xash3d-$game` launcher. It makes more sense to have individual derivations of xash3d, each with a different "set" of base games in the Nix store, with user modifications in `XASH3D_BASEDIR`.
> > That's what I do in mine, and I create a new derivation with:
> > ```
> >   xash3d-fwgs-full = self.xash3d-fwgs.withGames (g: [
> >     g.valve
> >     g.bshift
> >     ...
> >   ]);
> > ```
> 
> That's why to package this I avoided 2. Instead, you can build Xash3D without any problems, then you can put your assets in `$XDG_DATA_HOME/xash3d` and then run it the right game with the right wrapper.
> 
> I don't understand why you would want sets of games instead of just allowing to install each game individually. So what you want is for example this:
> 
>     * xash3d-set1 (with just valve)
> 
>     * xash3d-set2 (with valve, bshift, gearbox)
> 
>     * ...
> 
> 
> Instead of just exposing valve, bshift and gearbox as individual packages, and letting the user choose which ones to install ? What's the point behind that ?
> 
> Besides, you need to have one launcher per game. The key is this line in the wrapper:
> 
> ```
> exec ${xash3d-unwrapped}/bin/xash3d -game ${gamedir} $flags_dll $flags_clientlib "$@"
> ```
> 
> with the flags:
> 
> ```
>     if [ ! -f "$XASH3D_BASEDIR/valve/dlls/${dllname}_amd64.so" ]; then
>       flags_dll="-dll ${hlsdk}/${gamedir}/dlls/${dllname}_amd64.so"
>       flags_clientlib="-clientlib ${hlsdk}/${gamedir}/cl_dlls/client_amd64.so"
>     fi
> ```
> 
> (in retrospect this `if` is just useless. Will remove it)
> 
> See, instead of copying the hlsdks dlls in the user's assets and thus putting garbage in there, instead I specify to xash3d the location of the dlls when I launch it. And since every game has a different hlsdk, you need one launcher per game. This part is how I avoid your problem 2.


From a purist perspective, 2 isn't a problem - I personally want the assets system-wide, and not in my home directory.

From a realist perspective, due to the assets being proprietary (boo), there's not really a nice way to do it without user intervention (i.e. putting it in  `$XDG_DATA_HOME/xash3d`), so I guess I'm okay with this.
