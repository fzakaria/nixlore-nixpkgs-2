From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 25 Sep 2022 15:00:43 +0000
Message-ID: <177272.rc979418411@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979418411
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -53,8 +50,11 @@ let
>      hasLicense attrs &&
>      isUnfree (lib.lists.toList attrs.meta.license);
>  
> -  hasNoMaintainers = attrs:
> -    attrs ? meta.maintainers && (lib.length attrs.meta.maintainers) == 0;
> +  # TODO this would not warn for `meta.maintainers = null;`, fix this eventually ~piegames

```suggestion
```

This should be solved.
