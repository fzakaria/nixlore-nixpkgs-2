From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 18:17:38 +0000
Message-ID: <92106.rc449904625@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449707492@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449707492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449904625
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -66,21 +67,15 @@ in
> [...]
>          description = ''
>            The permissions to set for download-dir and incomplete-dir.
> -          They will be applied on every service start.
> +          If not null, they will be applied on every service start.
>          '';
>        };
>  
> -      port = mkOption {

@Ma27, yes but knowing whether `port` is declared or not is the tricky part and why I was reluctant about using `null`, hopefully the same can be achieved with `options.services.transmission.port.isDefined` and removing `port`'s `default`, which is my current proposal. Note also that using `mkDefault` as in the RFC0042's example would not work because `settings` is currently of type `types.attrs` not `format.json.type`, hence `settings.rpc-port` is not actually a NixOS module option where `mkDefault` has a meaning.
