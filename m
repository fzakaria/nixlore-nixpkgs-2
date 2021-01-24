From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sun, 24 Jan 2021 12:32:30 +0000
Message-ID: <110512.rc563285555@nixpkgs.nixlore.dev>
In-Reply-To: <110512.rc563283240@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.rc563283240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r563285555
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -8,10 +8,14 @@ let
> [...]
>      inherit mkDerivation;
>  
> -    agda = withPackages [] // { inherit withPackages; };
> +    agdaLib = import ../build-support/agda/lib.nix {
> +      inherit lib;
> +    };
> +
> +    agda = withPackages [] // { inherit withPackages; lib = agdaLib; };

The whole purpose of adding `agda.lib` was to make `interfaceFile` accessible in tests, and maybe future derivations.
