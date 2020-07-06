From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minc-tools: actually build Nifti support
Date: Mon, 06 Jul 2020 15:12:45 +0000
Message-ID: <91071.rc450291319@nixpkgs.nixlore.dev>
In-Reply-To: <91071.rc449931906@nixpkgs.nixlore.dev>
References: <91071@nixpkgs.nixlore.dev> <91071.rc449931906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91071#discussion_r450291319
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/minc-tools/default.nix b/pkgs/applications/science/biology/minc-tools/default.nix
> @@ -14,15 +14,19 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./fix-netcdf-header.patch ];
>  
> +  postPatch = ''
> +    # add missing CMake module to build NIFTI support
> +    # (the maintainers normally build libminc and minc-tools in a meta-project)

Fixed, thanks.
