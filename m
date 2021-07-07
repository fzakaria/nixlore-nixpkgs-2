From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 10:10:49 +0000
Message-ID: <127736.rc665234185@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc665069998@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc665069998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665234185
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -4,18 +4,20 @@ for i in $initialPath; do
> [...]
> +    cat "$setup"
> +} > "$out/setup"
>  
>  # Allow the user to install stdenv using nix-env and get the packages
>  # in stdenv.
>  mkdir $out/nix-support
> -if [ "$propagatedUserEnvPkgs" ]; then
> +if [ -n "${propagatedUserEnvPkgs:-}" ]; then

Actually this is interesting.
I've been running it as `/bin/osh -x -O strict:all`
just to be able to debug and to get "potential" bugs early.
This variable was actually undefined in some cases and so the script could fail.
What you are saying is that I should not run it with strict:all and just try to see what comes out of it?
