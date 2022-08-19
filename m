From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Fri, 19 Aug 2022 13:58:11 +0000
Message-ID: <186975.rc950219292@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc949492850@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc949492850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r950219292
X-GitHub-Login: roberth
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

I agree that it is not an essential feature.

You can remove `variant` from the parameter list and asserts here, because it didn't exist before your pr.

For the other two, you should add to the message what else to do, and you could link to the manual.

Removing `arch` is still somewhat of an experiment. I hope we can make this simplification without causing much trouble.
