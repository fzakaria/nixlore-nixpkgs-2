From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 13:20:19 +0000
Message-ID: <139514.rc717569085@nixpkgs.nixlore.dev>
In-Reply-To: <139514.r765432134@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.r765432134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r717569085
X-GitHub-Login: andychu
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

Unless the `-u` setting has changed, I would keep this as "$propgatedUserEnvPkgs"
