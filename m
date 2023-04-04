From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for multiple devices in the gpsd daemon
Date: Tue, 04 Apr 2023 00:47:05 +0000
Message-ID: <224554.rc1156594995@nixpkgs.nixlore.dev>
In-Reply-To: <224554.patch.0490524e15ac@nixpkgs.nixlore.dev>
References: <224554@nixpkgs.nixlore.dev> <224554.patch.0490524e15ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224554#discussion_r1156594995
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gpsd.nix b/nixos/modules/services/misc/gpsd.nix
> @@ -33,6 +31,17 @@ in
> [...]
> +      devices = mkOption {
> +        type = types.listOf types.str;
> +        default = [ ];
> +        description = lib.mdDoc ''
> +          List of devices that `gpsd` should subscribe to.  Same format `device`.
> +          Overrides `device` option.
>          '';
>        };

instead of adding an option that overrides another we should drop the old one. having two of these has no benefit, unlike eg `password`/`passwordFile` sets that have actual semantic difference.

a release notes entry and a `mkRemoveOptionModule` notice about the change should be enough to do that.
