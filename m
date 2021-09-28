From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 14:03:22 +0000
Message-ID: <139514.rc717612165@nixpkgs.nixlore.dev>
In-Reply-To: <139514.rc717569085@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.rc717569085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r717612165
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -18,6 +18,6 @@ mkdir $out
>  # Allow the user to install stdenv using nix-env and get the packages
>  # in stdenv.
>  mkdir $out/nix-support
> -if [ "$propagatedUserEnvPkgs" ]; then
> +if [[ -n "${propagatedUserEnvPkgs:-}" ]]; then

this change is more for styling consistency. This is how everywhere else non empty variables are being checked.
I don't know the edge case that this is suppose to cover. I would definitely want more information on why it's everywhere like this from one of the person who implemented it.
