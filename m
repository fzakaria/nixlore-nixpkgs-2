From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: add darwin support
Date: Wed, 04 Jan 2023 18:18:02 +0000
Message-ID: <208373.rc1061764340@nixpkgs.nixlore.dev>
In-Reply-To: <208373.rc1061529163@nixpkgs.nixlore.dev>
References: <208373@nixpkgs.nixlore.dev> <208373.rc1061529163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208373#discussion_r1061764340
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -19,6 +19,17 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-wdTBSmyA2I+gaSV577NNKA2oY2fdVTGmvV7h15NY1tU=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [ ./threads.patch ] ++ [
> +    (fetchpatch {
> +      name = "missing-override.patch";
> +      url =
> +        "https://github.com/souffle-lang/souffle/commit/da2d778f0cca94f206686546fa56b9ffc738ad75.patch";

Done. It was nixfmt choice to put in a different line. I only kept the nixfmt suggestions for the additions since there were a lots of changes in this file if I go along with it.

Eitherway, lines merged. I'm not 100% the conventions here. It's my first PR to nixpkgs.

Thanks for the review.
