From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Tue, 14 Mar 2023 22:45:29 +0000
Message-ID: <207359.rc1136313713@nixpkgs.nixlore.dev>
In-Reply-To: <207359.rc1059641887@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.rc1059641887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1136313713
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -62,13 +62,18 @@ let
>    ]
>    ++ nativeBuildInputs;
>  
> +  passthru' = {
> +    updateScript = ../../../../maintainers/scripts/update-octave-packages;
> +  }
> +  ++ passthru;

I had not tried anything. I put this down to work on some other projects. But I got something hacked together using `//` that seems to work as expected.
```sh
$ nix repl -I /home/karl/Repos
nix-repl> <nixpkgs>                                            
/home/karl/Repos/nixpkgs

nix-repl> pkgs = import <nixpkgs> {}                     

nix-repl> pkgs.octavePackages.statistics.passthru
{ updateScript = /home/karl/Repos/nixpkgs/maintainers/scripts/update-octave-packages; }
```
I am pushing two new commits that fix this issue. If we all agree, then I can rebase and squash those 2 commits into the one that introduced the `passthru.updateScript`, then do a big rebase on top of `master`, before we merge this in.
