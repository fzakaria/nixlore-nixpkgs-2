From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Fri, 19 Aug 2022 13:09:07 +0000
Message-ID: <186975.rc950172524@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc949492850@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc949492850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r950172524
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -110,8 +117,17 @@ rec {
> [...]
> +    , os ? null
> +    , arch ? null
> +    , variant ? null
>      }:
>  
> +    assert os != null -> throw "`os` parameter is no longer needed by `pullImage` function";
> +    assert arch != null -> throw "`arch` parameter is no longer needed by `pullImage` function";
> +    assert variant != null -> throw "`variant` parameter is no longer needed by `pullImage` function";

Well, I think that most people who are building docker image with nix already have their app tightly integrated in the nix ecosystem, and so they must evaluate a cross nixpkgs to compile their app for other platforms.
As you said in the original discussion about this change, the others functions don't work like that. If we revert this change, I think we should also edit the others functions to streamline the experience with dockerTools, creating a lot of breaking changes.
Moreover, the others functions require evaluating an extra cross nixpkgs to be able to pick the right arch / variant on the wanted system for which the container needs to run on (the value of these parameters depend on the output of the nix golang package that itself depends on the arch for which nixpkgs is being imported), so in nearly every case, if you want to cross-compile a container you will need to evaluate an extra cross nixpkgs (except if you use remote builder for each arch).
At least, doesn't this break the nix philosophy where we already have something to specify platforms specific things, does it ?

_Sorry for the long answer, but it seems necessary :grimacing:_
