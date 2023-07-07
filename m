From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: 2.06 -> unstable-2023-07-03
Date: Fri, 07 Jul 2023 09:21:04 +0000
Message-ID: <240887.rc1255526701@nixpkgs.nixlore.dev>
In-Reply-To: <240887.patch.163b243c2a1c@nixpkgs.nixlore.dev>
References: <240887@nixpkgs.nixlore.dev> <240887.patch.163b243c2a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240887#discussion_r1255526701
X-GitHub-Login: dblsaiko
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

would this work with runCommandNoCC?
