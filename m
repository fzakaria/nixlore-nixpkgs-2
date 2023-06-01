From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nyxt: 2.2.4 -> 3.1.0
Date: Thu, 01 Jun 2023 15:28:09 +0000
Message-ID: <235095.c1572270276@nixpkgs.nixlore.dev>
In-Reply-To: <235095@nixpkgs.nixlore.dev>
References: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095#issuecomment-1572270276
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also got it to work by registering systems as [immutable](https://asdf.common-lisp.dev/asdf.html#index-register_002dimmutable_002dsystem-1), I picked this up from [upstream](https://github.com/atlas-engineer/nyxt/blob/c8183c0d8a0a534ae3f71f2ed95ccb21f5f3d11d/libraries/nasdf/systems.lisp#L26-L37):
> 
> ```diff
> --- a/pkgs/development/lisp-modules/packages.nix
> +++ b/pkgs/development/lisp-modules/packages.nix
> @@ -430,13 +430,10 @@ let
>        pkgs.gnome.adwaita-icon-theme
>      ];
>  
> -    postConfigure = ''
> -      export CL_SOURCE_REGISTRY=$CL_SOURCE_REGISTRY:$(pwd)//
> -    '';
> -
>      buildScript = pkgs.writeText "build-nyxt.lisp" ''
>        (load "${super.nyxt.asdfFasl}/asdf.${super.nyxt.faslExt}")
>        (asdf:load-system :nyxt/gi-gtk-application)
> +      (map () 'asdf:register-immutable-system (asdf:already-loaded-systems))
>        (sb-ext:save-lisp-and-die "nyxt" :executable t
>                                         #+sb-core-compression :compression
>                                         #+sb-core-compression t
> ```
> 
> I don't know which approach is better though, appending to CL_SOURCE_REGISTRY or registering systems as immutable. Probably we should use whichever and we'll see if issues come up.

Nice catch! I think using `(map () 'asdf:register-immutable-system (asdf:already-loaded-systems))` should be fine since that's what upstream uses.
I did some further research and using `asdf:make` (which under the hood is just `asdf:operate :program-op`, it's also what the upstream makefile uses) would also work since it would apply `(map () 'asdf:register-immutable-system (asdf:already-loaded-systems))` thanks to the upstream function, but unfortunately I learned that if a system defines `:build-operation` (like Nyxt) then output translations are ignored for that operation (in this case `:program-op`) and it tries to place the executable where the .asd file is located, which is in the nix store, so it fails, but if `:build-operation` is not set then `asdf:operate :program-op` works normally and respects output translations, which would make it correctly place the executable in `/build/source` and make the build succeed, so that's a bit annoying :/

> Hmm right, so with the flag globally the dependencies would be "shared" between all lisp packages and nyxt. I would vote for increasing the heap globally, in all-packages.nix.

That's how I understood it working, so upping the heap globally would make sense to stop build duplication.
