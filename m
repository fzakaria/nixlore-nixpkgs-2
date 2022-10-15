From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Sat, 15 Oct 2022 13:14:48 +0000
Message-ID: <196123.rc996305183@nixpkgs.nixlore.dev>
In-Reply-To: <196123.rc996292645@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev> <196123.rc996292645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#discussion_r996305183
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
> @@ -21,48 +19,51 @@ stdenv.mkDerivation rec {
> [...]
> +      chromium
> +      grpc
> +      mercurial;
> +    inherit (python3Packages)
> +      fb-re2
> +      google-re2;
> +    haskell-re2 = haskellPackages.re2;
>    };

Usually yes, I think the intention was that because of mass-rebuilds it's hard to spot important packages that have r2 as a direct dependency and building all packages with `nixpkgs-review` is not feasible because of the amount of rebuilds.
