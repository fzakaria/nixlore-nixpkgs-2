From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: check that `url` is a string
Date: Thu, 01 Apr 2021 22:08:06 +0000
Message-ID: <118283.rc605972351@nixpkgs.nixlore.dev>
In-Reply-To: <118283.rc605967173@nixpkgs.nixlore.dev>
References: <118283@nixpkgs.nixlore.dev> <118283.rc605967173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118283#discussion_r605972351
X-GitHub-Login: vcunat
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

Empty `url` is the default.  We really want to throw something if neither is passed.
