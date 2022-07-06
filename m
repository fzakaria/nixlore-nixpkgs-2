From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zafiro-icons: 1.1 -> 1.2
Date: Wed, 06 Jul 2022 12:22:22 +0000
Message-ID: <180332.rc914773194@nixpkgs.nixlore.dev>
In-Reply-To: <180332.rc914770408@nixpkgs.nixlore.dev>
References: <180332@nixpkgs.nixlore.dev> <180332.rc914770408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180332#discussion_r914773194
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/zafiro-icons/default.nix b/pkgs/data/icons/zafiro-icons/default.nix
> @@ -26,10 +27,26 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> +    runHook preInstall
> +
> +    # remove spaces from filesnames because that causes gtk-update-icon-cache to
> +    # fail
> +    while read file; do
> +      mv "$file" "$(tr ' ' - <<<$file)"
> +    done < <( find . -name "* *" )

No need to look for file names with spaces. It is just a single file with a problematic file name. It is not in master any more. Removing it is better.
