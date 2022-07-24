From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-folders: fix missing dependency
Date: Sun, 24 Jul 2022 19:33:36 +0000
Message-ID: <182628.c1193380625@nixpkgs.nixlore.dev>
In-Reply-To: <182628@nixpkgs.nixlore.dev>
References: <182628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182628#issuecomment-1193380625
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @romildo By any chance would you have some time to review this please ? It is linked to the color argument in `papirus-icon-theme` and I don't know why the bug didn't show up when I tested it. I added a `propagatedBuildInputs` for `getent` hoping it will be available when installing `papirus-icon-theme`
> 
> When I have first tested building `papirus-icon-theme` with a different color it worked for me. I have used the command line:
> 
> ```
> $ nix-build --option sandbox true -K -E 'with import ./. {}; papirus-icon-theme.override { color="red"; }'
> ```
> 
> But now it is failing too.
> 
> On my NixOS system `getent` is already found in `$PATH`. It is provided by `glibc.bin`:
> 
> ```
> $ readlink -f $(which getent)
> /nix/store/slkw2qamzs6w441jgan1nj64xzwcgwmw-glibc-2.34-210-bin/bin/getent
> ```
> 
> I do not know why it is not found when building `papirus-icon-theme` anymore.
> 
> Adding `getent` as a (propagated or not) dependence will not add `${getent}/bin` into `$PATH` when `papirus-folders` is installed. It would be available in `$PATH` only at build time.
> 
> There are two solutions for the problem here:
> 
>     1. wrapp the `papirus-folders` script in order to add `${getent}/bin` to the `PATH` environment variable before calling the original script
> 
>     2. patch the original script `papirus-folders` to explicitly include the full path to `getent`
> 
> 
> I prefer the second solution.
> 
> You can just add something like the following (untested):
> 
> ```nix
>   postPatch = ''
>     substituteInPlace papirus-folder --replace getent ${getent}/bin/getent
>   ''
> ```

Got it, agree with you for the second solution. Modified it and tested it.
