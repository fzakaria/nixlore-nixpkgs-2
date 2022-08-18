From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Thu, 18 Aug 2022 18:52:36 +0000
Message-ID: <186975.rc949492850@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r949492850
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

I may have been too quick to dismiss the `arch` and `variant` as unnecessary, because a base image may be more general than the platform for which you want to build your own things. Evaluating an extra cross nixpkgs seems a bit disproportionate for this use case.
