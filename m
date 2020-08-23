From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeModulesClosure: fixup firmware extraction
Date: Sun, 23 Aug 2020 13:18:51 +0000
Message-ID: <96008.rc475218585@nixpkgs.nixlore.dev>
In-Reply-To: <96008.rc475213901@nixpkgs.nixlore.dev>
References: <96008@nixpkgs.nixlore.dev> <96008.rc475213901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96008#discussion_r475218585
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -68,7 +68,11 @@ done
>  
>  mkdir -p $out/lib/firmware
>  for module in $(cat closure); do
> -    for i in $(modinfo -F firmware $module); do
> +    for i in $(modinfo -b $kernel --set-version "$version" -F firmware $module); do
> +        # $ modinfo -F firmware unix
> +        # name:           unix
> +        if test "$i" = "name:"; then break; fi

I think the intention was probably to use `continue` instead of `break`.
Actually the man page of `modinfo` does say

> modinfo by default lists each attribute of the module in form fieldname : value, for easy reading. The filename is listed the same way (although it's not really an attribute).

but I agree that it should probably not do so if `-F` is given..
