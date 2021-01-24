From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sun, 24 Jan 2021 13:26:07 +0000
Message-ID: <110512.c766347847@nixpkgs.nixlore.dev>
In-Reply-To: <110512@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#issuecomment-766347847
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another option would be using `lib.extend` to add the functions to `lib` for this scope (instead of passing round `lib` and `agdaLib` everywhere
> 
> Sounds good. IIURC that also allow us to write `pkgs.agdaPackages.lib.interfaceFile`, which would also be better IMO. Unfortunately I don't know how to use `lib.extend`
> 
> I tried to replace
> 
> ```
> agdaLib = ...
> ```
> 
> with
> 
> ```
> lib = lib.extend (final: prev: {
>   inherit (import ../build-support/agda/lib.nix {
>     inherit lib;
>   });
> });
> ```
> 
> but this doesn't work.

You're first use of inherit doesn't really make sense here.

I think you want

```
lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { inherit lib; });
```

On a side note I'm not sure if `build-support` is the right place for this to live, but I also don't know where would be better

EDIT: I made a mistake here, it should be `{ lib = prev; }` instead of `{ inherit lib; }` above
