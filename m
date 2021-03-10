From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Wed, 10 Mar 2021 23:55:14 +0000
Message-ID: <106599.rc591965464@nixpkgs.nixlore.dev>
In-Reply-To: <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r591965464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnss-sdr/default.nix b/pkgs/applications/radio/gnss-sdr/default.nix
> @@ -29,27 +30,30 @@ stdenv.mkDerivation rec {
>      sha256 = "0a3k47fl5dizzhbqbrbmckl636lznyjby2d2nz6fz21637hvrnby";
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  nativeBuildInputs = [
> +    cmake
> +    gnuradio.unwrapped.python
> +    gnuradio.unwrapped.python.pkgs.Mako

Maybe use with here.
