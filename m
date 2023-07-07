From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: 2.06 -> unstable-2023-07-03
Date: Fri, 07 Jul 2023 10:23:00 +0000
Message-ID: <240887.rc1255607695@nixpkgs.nixlore.dev>
In-Reply-To: <240887.rc1255526701@nixpkgs.nixlore.dev>
References: <240887@nixpkgs.nixlore.dev> <240887.rc1255526701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240887#discussion_r1255607695
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -42,8 +40,35 @@ let
> [...]
> +    rev = "6425c12cd77ad51ad24be84c092aefacf0875089";
> +    hash = "sha256-PSCa993Reph6w9+leE4a/9E6vIALdOqU3FZEPwasFyk=";
> +  };
>  
> +  # HACK: the translations are stored on a different server,
> +  # not versioned and not included in the git repo, so fetch them
> +  # and hope they don't change often
> +  locales = runCommand "grub-locales" {

There is no `runCommandNoCC` anymore, `runCommand` is always `NoCC`.
