From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] fhs-userenv-bubblewrap: Support ld.so.conf/cache
Date: Fri, 30 Oct 2020 21:45:46 +0000
Message-ID: <102178.rc515396780@nixpkgs.nixlore.dev>
In-Reply-To: <102178.patch.6a917e8c8d64@nixpkgs.nixlore.dev>
References: <102178@nixpkgs.nixlore.dev> <102178.patch.6a917e8c8d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102178#discussion_r515396780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -38,9 +38,10 @@ let
>    # these match the host's architecture, glibc_multi is used for multilib
>    # builds. glibcLocales must be before glibc or glibc_multi as otherwiese
>    # the wrong LOCALE_ARCHIVE will be used where only C.UTF-8 is available.
> +  glibc = with pkgs; (if isMultiBuild then glibc_multi else glibc);

I think the infinit recursion is occurring here. Can the pkgs be removed and glibc added directly?
