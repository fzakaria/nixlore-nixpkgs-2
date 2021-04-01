From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: check that `url` is a string
Date: Thu, 01 Apr 2021 21:54:48 +0000
Message-ID: <118283.rc605967173@nixpkgs.nixlore.dev>
In-Reply-To: <118283.patch.e5ec487840c4@nixpkgs.nixlore.dev>
References: <118283@nixpkgs.nixlore.dev> <118283.patch.e5ec487840c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118283#discussion_r605967173
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -104,7 +104,9 @@ let
>      if urls != [] && url == "" then
>        (if lib.isList urls then urls
>         else throw "`urls` is not a list")
> -    else if urls == [] && url != "" then [url]
> +    else if urls == [] && url != "" then
> +      (if lib.isString url then [url]
> +       else throw "`url` is not a string")

Wouldn't this work as well? Or do we _really_ have to check that the string is nonempty? I guess this would fail descriptively enough when actually fetching?

```suggestion
    else if urls == [] && builtins.isString url then [url]
```
