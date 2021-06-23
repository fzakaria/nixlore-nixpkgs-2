From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 06:25:52 +0000
Message-ID: <127736.rc656794662@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc656793832@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc656793832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r656794662
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -995,10 +997,10 @@ configurePhase() {
>      fi
> 
>      if [ -n "$configureScript" ]; then
> -        # Old bash empty array hack
> -        # shellcheck disable=SC2086
> -        local flagsArray=(
> -            $configureFlags ${configureFlagsArray+"${configureFlagsArray[@]}"}
> +        IFS=" " read -r -a configureFlagsTemp <<< "$configureFlags"

This might be one of those things that was only an issue pre-Bash4?
