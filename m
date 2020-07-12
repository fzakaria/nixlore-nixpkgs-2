From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 12 Jul 2020 07:41:22 +0000
Message-ID: <92106.rc453281497@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449915484@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449915484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r453281497
X-GitHub-Login: flokli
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

I agree with @aanderse here. Sandboxing is not a boolean, but something very fuzzy.

Most of the options make sense in general. Those where an opt-out make sense with `mkDefault`, so opting-out becomes easier.
