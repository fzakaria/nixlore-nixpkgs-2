From: "SeniorMatt" <SeniorMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Thu, 04 Dec 2025 18:10:34 +0000
Message-ID: <126590.c3613656043@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3613656043
X-GitHub-Login: SeniorMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Today I thought I'd look into this issue again, since it's the only thing that isn't working well enough for me to use NixOS as a daily driver.
> > So I tried a few other approaches and eventually came up with a functioning workaround:
> > { config, pkgs, lib, ... }:
> > {
> > nixpkgs.overlays = lib.singleton (final: prev: {
> > kdePackages = prev.kdePackages // {
> > plasma-workspace = let
> > ```
> >     # the package we want to override
> >     basePkg = prev.kdePackages.plasma-workspace;
> > 
> >     # a helper package that merges all the XDG_DATA_DIRS into a single directory
> >     xdgdataPkg = pkgs.stdenv.mkDerivation {
> >       name = "${basePkg.name}-xdgdata";
> >       buildInputs = [ basePkg ];
> >       dontUnpack = true;
> >       dontFixup = true;
> >       dontWrapQtApps = true;
> >       installPhase = ''
> >         mkdir -p $out/share
> >         ( IFS=:
> >           for DIR in $XDG_DATA_DIRS; do
> >             if [[ -d "$DIR" ]]; then
> >               cp -r $DIR/. $out/share/
> >               chmod -R u+w $out/share
> >             fi
> >           done
> >         )
> >       '';
> >     };
> > 
> >     # undo the XDG_DATA_DIRS injection that is usually done in the qt wrapper
> >     # script and instead inject the path of the above helper package
> >     derivedPkg = basePkg.overrideAttrs {
> >       preFixup = ''
> >         for index in "''${!qtWrapperArgs[@]}"; do
> >           if [[ ''${qtWrapperArgs[$((index+0))]} == "--prefix" ]] && [[ ''${qtWrapperArgs[$((index+1))]} == "XDG_DATA_DIRS" ]]; then
> >             unset -v "qtWrapperArgs[$((index+0))]"
> >             unset -v "qtWrapperArgs[$((index+1))]"
> >             unset -v "qtWrapperArgs[$((index+2))]"
> >             unset -v "qtWrapperArgs[$((index+3))]"
> >           fi
> >         done
> >         qtWrapperArgs=("''${qtWrapperArgs[@]}")
> >         qtWrapperArgs+=(--prefix XDG_DATA_DIRS : "${xdgdataPkg}/share")
> >         qtWrapperArgs+=(--prefix XDG_DATA_DIRS : "$out/share")
> >       '';
> >     };
> > 
> >   in derivedPkg;
> > };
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
> > });
> > }
> > This fixes the problems that I had in my earlier tries - the modified plasmashell not being picked up at system boot (I'm still not entirely sure what the cause was; probably some hardcoded references between different executables in the package).
> > The downside is that the package now needs to be recompiled on update (taking like 10 minutes on my PC).
> > [@SuperSandro2000](https://github.com/SuperSandro2000) I have very little experience with nixpkgs, so I have no idea if this workaround would actually be viable as a "solution" to this issue; but maybe it can at least serve as an idea.
> > Surely this workaround isn't perfect, since it introduces file duplication and possibly some cache-bloat - but maybe it would be acceptable as some kind of opt-in option?
> 
> This feels overall much snappier!
> 
> Big thanks to you [@mbleichner](https://github.com/mbleichner)! This needs to get merged asap...

TRUE! I almost switched from NixOS because of that. Just think about how many other users might do that without knowing that it is not the NixOS's performance issue.
