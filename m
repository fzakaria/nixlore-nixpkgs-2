From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 00:32:37 +0000
Message-ID: <144197.c958529790@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958529790
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The remaining failure is easy to reproduce:
> > ```
> > $ nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks 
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
> > Help is welcome :)
> 
> Not sure what is happening here. Looks like maybe `nix` 2.4 changed something in how paths are calculated?
> 
> I am getting many `error: path '/nix/store/something` is not valid. After I simplify where the error occurs (generally by removing some function call that manipulates a `src` or `path`), the evaluation advances until it hits the next error.
> 
> For example, this is the changes I made locally (they're clearly wrong, however I just wanted to see if I could finish the test):
> 
> ```diff
> diff --git a/lib/sources.nix b/lib/sources.nix
> index ae2df723521..23933a4751d 100644
> --- a/lib/sources.nix
> +++ b/lib/sources.nix
> @@ -239,7 +239,8 @@ let
>      {
>        _isLibCleanSourceWith = true;
>        inherit origSrc filter name;
> -      outPath = builtins.path { inherit filter name; path = origSrc; };
> +      # outPath = builtins.path { inherit filter name; path = origSrc; };
> +      outPath = origSrc;
>      };
>  
>  in {
> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> index 9d59bdfe088..72993f0fb1c 100644
> --- a/pkgs/applications/networking/cluster/k3s/default.nix
> +++ b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -243,7 +243,8 @@ stdenv.mkDerivation rec {
>    version = k3sVersion;
>  
>    # `src` here is a workaround for the updateScript bot. It couldn't be empty.
> -  src = builtins.filterSource (path: type: false) ./.;
> +  # src = builtins.filterSource (path: type: false) ./.;
> +  src = ./.;
>  
>    # Important utilities used by the kubelet, see
>    # https://github.com/kubernetes/kubernetes/issues/26093#issuecomment-237202494
> diff --git a/pkgs/tools/misc/fx_cast/node-packages.nix b/pkgs/tools/misc/fx_cast/node-packages.nix
> index c724f560574..33c3e342d9c 100644
> --- a/pkgs/tools/misc/fx_cast/node-packages.nix
> +++ b/pkgs/tools/misc/fx_cast/node-packages.nix
> @@ -1694,11 +1694,12 @@ in
>    nodeDependencies = nodeEnv.buildNodeDependencies (lib.overrideExisting args {
>      src = stdenv.mkDerivation {
>        name = args.name + "-package-json";
> -      src = nix-gitignore.gitignoreSourcePure [
> -        "*"
> -        "!package.json"
> -        "!package-lock.json"
> -      ] args.src;
> +      # src = nix-gitignore.gitignoreSourcePure [
> +      #   "*"
> +      #   "!package.json"
> +      #   "!package-lock.json"
> +      # ] args.src;
> +      src = args.src;
>        dontBuild = true;
>        installPhase = "mkdir -p $out; cp -r ./* $out;";
>      };
> ```
> 
> And now got stuck on `python3.8-datashader-0.13.0` derivation.

Yeah, I can't figure this out either. Tagging @edolstra so he can take a look.
