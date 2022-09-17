From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 11:54:53 +0000
Message-ID: <191171.rc973577298@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc970843153@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc970843153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r973577298
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -15,7 +15,8 @@ let
>  
>    # See discussion at https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298385426
>    # for why this defaults to false, but I (@copumpkin) want to default it to true soon.
> -  shouldCheckMeta = config.checkMeta or false;
> +  # That comment is 5 years old, I think it's time to default to true. See also #191124 ~piegames
> +  shouldCheckMeta = config.checkMeta or true;

```suggestion
  shouldCheckMeta = config.checkMeta;
```

Could you add `checkMeta` to `pkgs/top-level/config.nix`? That way it's documented in the manual, including the default.
