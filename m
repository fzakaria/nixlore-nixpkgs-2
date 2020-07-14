From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Tue, 14 Jul 2020 23:58:55 +0000
Message-ID: <92106.rc454711883@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449915484@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449915484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r454711883
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -100,51 +101,113 @@ in
> [...]
> +          Useful to merge a file which is better kept out of the Nix store
> +          because it contains sensible data like <literal>rpc-password</literal>.
> +        '';
> +        default = "/dev/null";
> +        example = "/var/lib/secrets/transmission/settings.json";
> +      };
> +
> +      enableSandbox = mkOption {

I've removed this `enableSandbox` using `systemd-analyze security transmission` to set all the options accordingly to get the best score while maintaining transmission working.
I've also updated the apparmor profile which was missing paths specific to transmission, but also paths normally set in <abstractions/base> but which are not yet patched to fit NixOS. Leaving these paths until they become no longer needed if another PR makes AppArmor better integrated into NixOS.
