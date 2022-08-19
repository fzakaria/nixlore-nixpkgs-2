From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Fri, 19 Aug 2022 16:24:24 +0000
Message-ID: <186975.rc950369764@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc949492850@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc949492850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r950369764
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

Ok, I'll work on this and all the remaining comments in the PR over the weekend. I will do my best to help you and make this change as smooth as possible.
