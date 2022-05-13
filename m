From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 06:53:55 +0000
Message-ID: <172736.rc872056932@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.a1cf24939404@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.a1cf24939404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872056932
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,177 @@ rec {
> [...]
> +          mkdir -p "$out"{/tmp,${storeDir},${sandboxBuildDir}}
> +
> +          # Directories for internet access and POSIX compat
> +          mkdir -p "$out"{/etc/ssl/certs,/bin,/usr/bin}
> +          # Allows Nix binaries to find CA certificates for internet access
> +          ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt "$out"/etc/ssl/certs/ca-certificates.crt
> +          # POSIX compat, for shell scripts and co.
> +          ln -s ${bashInteractive}/bin/sh "$out"/bin/sh

pkgs.dockerTools.binSh
