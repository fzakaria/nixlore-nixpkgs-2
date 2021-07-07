From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 06:09:25 +0000
Message-ID: <127736.rc665069998@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.3b32d74601b2@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.3b32d74601b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665069998
X-GitHub-Login: andychu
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

A few comments:

1. FWIW this shouldn't be affected by OSH.   That is, strictly speaking, no change is necessary (I worry about people being confused based on the PR).
2. And it seems like the `:-` is a behavior change and not a style change?  Maybe that is intended.
3. Since you're using `[[` everywhere, you could also use it here.
