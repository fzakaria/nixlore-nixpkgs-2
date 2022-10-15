From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Sat, 15 Oct 2022 11:23:07 +0000
Message-ID: <196123.rc996292645@nixpkgs.nixlore.dev>
In-Reply-To: <196123.patch.d4ca1b8a899d@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev> <196123.patch.d4ca1b8a899d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#discussion_r996292645
X-GitHub-Login: azahi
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

Do we really need to add these build tests here? Isn't it implied that we are going to rebuild these packages anyway given that the output of `re2` changes?
