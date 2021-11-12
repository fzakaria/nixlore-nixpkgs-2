From: "welteki" <welteki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faas-cli: 0.13.13 -> 0.13.15
Date: Fri, 12 Nov 2021 12:44:03 +0000
Message-ID: <145080.rc748258855@nixpkgs.nixlore.dev>
In-Reply-To: <145080.rc744889134@nixpkgs.nixlore.dev>
References: <145080@nixpkgs.nixlore.dev> <145080.rc744889134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145080#discussion_r748258855
X-GitHub-Login: welteki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
> @@ -9,15 +9,15 @@ in
>  buildGoModule rec {
>    pname = "faas-cli";
>    # When updating version change rev.
> -  version = "0.13.13";
> -  rev = "72816d486cf76c3089b915dfb0b66b85cf096634";
> +  version = "0.13.15";
> +  rev = "b562392b12a78a11bcff9c6fca5a47146ea2ba0a";
>    platform = faasPlatform stdenv.targetPlatform;

You are right, my mistake. I was confused and thought this was about the `rev` again.

The `platform` value is used in the linker flags. The `faasPlatform` function maps the cpu name to the format that is expected by faas-cli.

https://github.com/NixOS/nixpkgs/blob/255cebd8bc1abe11362751f96312c6e63e3e93c8/pkgs/development/tools/faas-cli/default.nix#L3-L7
