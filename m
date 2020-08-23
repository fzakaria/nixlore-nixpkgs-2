From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeModulesClosure: fixup firmware extraction
Date: Sun, 23 Aug 2020 12:32:42 +0000
Message-ID: <96008.rc475213901@nixpkgs.nixlore.dev>
In-Reply-To: <96008.patch.70bc1a3f4951@nixpkgs.nixlore.dev>
References: <96008@nixpkgs.nixlore.dev> <96008.patch.70bc1a3f4951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96008#discussion_r475213901
X-GitHub-Login: lheckemann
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

Should this really break, as opposed to skipping the line? Maybe piping modinfo into `grep -v ^name:` would make more sense?

That said, this seems to me like modinfo is behaving incorrectly, given its manpage ­— it should only print the value of the field if given a `-F` option.
