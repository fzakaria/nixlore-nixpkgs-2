From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: Add zfs to wrapper if enabled
Date: Fri, 25 Mar 2022 03:12:11 +0000
Message-ID: <165725.rc834920838@nixpkgs.nixlore.dev>
In-Reply-To: <165725@nixpkgs.nixlore.dev>
References: <165725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165725#discussion_r834920838
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -256,10 +256,13 @@ let
> [...]
> -      else throw "Unhandled backend: ${cfg.backend}";
> +    path = let
> +      engine =
> +        if cfg.backend == "docker" then config.virtualisation.docker.package
> +        else if cfg.backend == "podman" then config.virtualisation.podman.package
> +        else throw "Unhandled backend: ${cfg.backend}";
> +    in [ engine ]
> +      ++ lib.optional (builtins.elem "zfs" config.boot.supportedFilesystems) config.boot.zfs.package;

I'll rephase my comment:  _nothing_ should be added here, it should be done it the docker and podman modules so we don't introduce any potential differences between them and this module.
