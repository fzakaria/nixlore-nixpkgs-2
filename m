From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Fri, 04 Nov 2022 16:45:55 +0000
Message-ID: <199077.rc1014253149@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1012138624@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1012138624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1014253149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -216,7 +216,9 @@ in {
>                default = name;
>                description = lib.mdDoc ''
>                  The path to the folder which should be shared.
> -              '';
> +                If it is not an absolute path, it is relative to
> +                [dataDir](#opt-services.syncthing.dataDir).
> +              '';  # because the working directory is set to `dataDir`

I don't want to write code that judges whether a path is relative. I suggest using `types.path` and removing the default value. This would throw an error for anyone using a relative path or one starting with `~`. For 23.05, the default can be set to `cfg.dataDir + "/" + name`.
