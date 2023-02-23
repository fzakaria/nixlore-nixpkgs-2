From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: add extraEnv argument
Date: Thu, 23 Feb 2023 12:25:30 +0000
Message-ID: <213378.rc1115607571@nixpkgs.nixlore.dev>
In-Reply-To: <213378.rc1115597457@nixpkgs.nixlore.dev>
References: <213378@nixpkgs.nixlore.dev> <213378.rc1115597457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213378#discussion_r1115607571
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -249,6 +251,9 @@ in buildFHSUserEnv rec {
>  
>      ${exportLDPath}
>      ${fixBootstrap}
> +
> +    set -o allexport # Export the following env vars

The shell script ends there with an exec, so I don't think that's necessary.
