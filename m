From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools ca-certificates.crt helper
Date: Sun, 01 May 2022 06:07:36 +0000
Message-ID: <170906.rc862427776@nixpkgs.nixlore.dev>
In-Reply-To: <170906.rc862340062@nixpkgs.nixlore.dev>
References: <170906@nixpkgs.nixlore.dev> <170906.rc862340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170906#discussion_r862427776
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -773,6 +773,11 @@ rec {
>      ln -s ${bashInteractive}/bin/bash $out/bin/sh
>    '';
>  
> +  # This provides /etc/ssl/certs/ca-certificates.crt
> +  caCertificates = runCommand "ca-certificates" { } ''
> +    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/ssl/certs/ca-certificates.crt

The symlinks are setup by the nixos ca module. If the package provided the symlinks itself, it wouldn't be of much help, since they would still be under the full store path, wouldn't they? It would work with the docker specific use case, since the image builders create the symlinks at the root directory, but eg for NixOS you'd still need the extra logic outside the package to provide the links.
