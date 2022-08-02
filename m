From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Tue, 02 Aug 2022 09:42:11 +0000
Message-ID: <184522.rc935340796@nixpkgs.nixlore.dev>
In-Reply-To: <184522.rc935336162@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.rc935336162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r935340796
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -47,6 +47,16 @@ let
> [...]
> +      extraArgs = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = ''
> +          Extra command line arguments passed to kanata.
> +
> +          If the port flag is used, you need to change some network-related
> +          hardening options of this systemd service using lib.mkForce.

Which one do you think is better?
- provide an option `port`. if `port` is not `null`, change needed hardening options
- list hardening options needing to be changed in the description
