From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: update deleteVendor docs
Date: Wed, 12 Aug 2020 11:03:10 +0000
Message-ID: <95246.rc469178531@nixpkgs.nixlore.dev>
In-Reply-To: <95246.patch.87d007c4984c@nixpkgs.nixlore.dev>
References: <95246@nixpkgs.nixlore.dev> <95246.patch.87d007c4984c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95246#discussion_r469178531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -85,11 +85,16 @@ let
>        runHook preBuild
>  
>        if [ ${deleteFlag} == "true" ]; then
> -        rm -rf vendor
> +        if [ ! -e vendor ]; then

How about?

```suggestion
        if [ ! -d vendor ]; then
```
