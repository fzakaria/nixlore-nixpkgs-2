From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeModulesClosure: fixup firmware extraction
Date: Sun, 23 Aug 2020 16:42:08 +0000
Message-ID: <96008.rc475239843@nixpkgs.nixlore.dev>
In-Reply-To: <96008.rc475213901@nixpkgs.nixlore.dev>
References: <96008@nixpkgs.nixlore.dev> <96008.rc475213901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96008#discussion_r475239843
X-GitHub-Login: baloo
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

The intention is to "continue" to the next module. But because it's two nested loops, I break the inner one, otherwise (using the example provided) we match on `name:` which we would continue/skip, then we're feeded  `unix` (which is wrong too).

We should break the inner one, and continue on the outer one.
