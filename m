From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Add passthru, and change some pre/post hooks
Date: Wed, 01 Jun 2022 16:01:47 +0000
Message-ID: <175749.rc886980046@nixpkgs.nixlore.dev>
In-Reply-To: <175749.rc886910864@nixpkgs.nixlore.dev>
References: <175749@nixpkgs.nixlore.dev> <175749.rc886910864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175749#discussion_r886980046
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -9,13 +9,15 @@
>  , icu
>  , fontconfig
>  , lua
> +# Use this to override the lua environment used by sile
> +, luaEnv ? null

I thought about that too, but occasionally I see reviews by @SuperSandro2000 that instruct not to do this (if that's what you meant):

```suggestion
, luaEnv ? lua.withPackages(ps: with ps; [...])
```

Because it may cause undefined behavior if `lua` is overridden as well. Perhaps @SuperSandro2000 may give a 2nd explanation as to why this is discouraged. I think it's also more readable the way it is now.
