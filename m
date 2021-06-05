From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mwprocapture: 1.2.4177 -> 1.3.0.4236
Date: Sat, 05 Jun 2021 19:43:02 +0000
Message-ID: <125110.rc646028428@nixpkgs.nixlore.dev>
In-Reply-To: <125110.rc644916518@nixpkgs.nixlore.dev>
References: <125110@nixpkgs.nixlore.dev> <125110.rc644916518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125110#discussion_r646028428
X-GitHub-Login: SuperSandro2000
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

Just use https if there is https. The contents of Debian mirrors are fully signed or anyone could do whatever with them. They also still offer the terrible insecure ftp protocol.

> https may instead be an added risk for failed builds if the source has certificate or other configuration problems.

There is always a risk that the download somehow doesn't work. If that happens we can think about it at the time. As soon as the archive is build on hydra it is cached anyway so the download normally only happens a few times and then is only downloaded from the cache.
