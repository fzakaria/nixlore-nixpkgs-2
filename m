From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Wed, 02 Nov 2022 18:13:02 +0000
Message-ID: <199077.rc1012138624@nixpkgs.nixlore.dev>
In-Reply-To: <199077.patch.585cf5de84f1@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.patch.585cf5de84f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1012138624
X-GitHub-Login: infinisil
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

Yeah this also seems like a breaking change to me. Whereas previously `path = "foo"` would be `/foo`, it would be `/var/lib/syncthing/foo` instead with this change.

But also, are relative paths even useful? How about just documenting that people can use `path = config.services.syncthing.dataDir + "/some/path"` if one wants it relative to the syncthing data directory. We could even disallow relative paths entirely to get rid of the potential confusion ("relative to what?").
