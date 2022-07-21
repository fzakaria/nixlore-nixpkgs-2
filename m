From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Thu, 21 Jul 2022 10:12:08 +0000
Message-ID: <181821.rc926502193@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875339@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r926502193
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -30,7 +35,12 @@ stdenv.mkDerivation rec {
>    preCheck = ''
>      export LD_LIBRARY_PATH=`pwd`''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
>    '';
> -  checkTarget = "criterion_tests test";
> +  checkTarget = "test";
> +
> +  patchPhase = ''

Might use `preConfigure` like the boxfort package did for consistency
