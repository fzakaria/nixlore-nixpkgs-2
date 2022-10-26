From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Wed, 26 Oct 2022 11:15:56 +0000
Message-ID: <197639.rc1005547017@nixpkgs.nixlore.dev>
In-Reply-To: <197639.rc1004875369@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.rc1004875369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1005547017
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
> @@ -37,7 +38,9 @@ in {
>    inherit gnuradio;
>    inherit (gnuradio) python;
>  
> -  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
> +  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix {
> +    inherit darwin;

@jiegec could you please check if commit `gnuradio3_8Packages.osmosdr: add missing framework on darwin` needs all of the `inherit darwin;` lines?
