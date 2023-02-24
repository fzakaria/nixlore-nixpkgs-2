From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 2.20.0 -> 3.1.0
Date: Fri, 24 Feb 2023 10:32:52 +0000
Message-ID: <215429.rc1116799897@nixpkgs.nixlore.dev>
In-Reply-To: <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
References: <215429@nixpkgs.nixlore.dev> <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215429#discussion_r1116799897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
> @@ -37,29 +41,23 @@ buildPythonPackage rec {
> [...]
>      re-assert
> -  ];
> -
> -  buildInputs = [
> -    # Required for rust test on x86_64-darwin
> -    libiconv
> -  ];
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ libiconv ];

libiconv is null on linux so we could remove this check
