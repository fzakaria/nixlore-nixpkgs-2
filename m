From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mwprocapture: 1.2.4177 -> 1.3.0.4236
Date: Thu, 03 Jun 2021 21:01:45 +0000
Message-ID: <125110.rc645122969@nixpkgs.nixlore.dev>
In-Reply-To: <125110.rc644916518@nixpkgs.nixlore.dev>
References: <125110@nixpkgs.nixlore.dev> <125110.rc644916518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125110#discussion_r645122969
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
> @@ -14,15 +11,15 @@ let
> [...]
>  stdenv.mkDerivation rec {
> -  name = "mwprocapture-1.2.${version}-${kernel.version}";
> -  version = "4177";
> +  name = "mwprocapture-1.3.0.${version}-${kernel.version}";
> +  version = "4236";
>  
>    src = fetchurl {
>      url = "http://www.magewell.com/files/drivers/ProCaptureForLinux_${version}.tar.gz";

I think that https here doesn't give us any advantages? [Debian mirrors](https://www.debian.org/CD/http-ftp/#mirrors) rarely provide https, and the signing in use there is less robust than a pre-known hash like we have. https may instead be an added risk for failed builds if the source has certificate or other configuration problems.

While I prefer http, if that is best practice or convention on NixOS I don't mind changing it. I looked at the [manual](https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers) and the example there gives http, for what it's worth.
