From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:34:16 +0000
Message-ID: <177272.rc979078032@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979078032
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -53,6 +50,7 @@ let
>      hasLicense attrs &&
>      isUnfree (lib.lists.toList attrs.meta.license);
>  
> +  # TODO this would not warn for `meta.maintainers = null;`, fix this eventually ~piegames
>    hasNoMaintainers = attrs:
>      attrs ? meta.maintainers && (lib.length attrs.meta.maintainers) == 0;

```suggestion
  hasNoMaintainers = pkg: let
    maintainers = lib.attrByPath [ "meta" "maintainers" ] [] pkg;
  in 
    (lib.length maintainers) == 0;
```

To circumvent problems for e.g. when `meta.maintainers` is missing. Not sure how we could ensure we get the correct type (a list).
