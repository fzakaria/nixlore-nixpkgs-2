From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 14:56:37 +0000
Message-ID: <172736.rc872490905@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872056711@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872056711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872490905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,177 @@ rec {
> [...]
> +        } ''
> +          # Directories that are later made writable in fakeRootCommands
> +          mkdir -p "$out"{/tmp,${storeDir},${sandboxBuildDir}}
> +
> +          # Directories for internet access and POSIX compat
> +          mkdir -p "$out"{/etc/ssl/certs,/bin,/usr/bin}
> +          # Allows Nix binaries to find CA certificates for internet access
> +          ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt "$out"/etc/ssl/certs/ca-certificates.crt

Good point, switching to this instead
