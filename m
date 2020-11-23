From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/factorio: add openFirewall option
Date: Mon, 23 Nov 2020 23:35:13 +0000
Message-ID: <103821.rc529065315@nixpkgs.nixlore.dev>
In-Reply-To: <103821.patch.736d5e4be3be@nixpkgs.nixlore.dev>
References: <103821@nixpkgs.nixlore.dev> <103821.patch.736d5e4be3be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103821#discussion_r529065315
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -49,8 +49,13 @@ in
> [...]
>            The port to which the service should bind.
> -
> -          This option will also open up the UDP port in the firewall configuration.
> +        '';
> +      };
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

Actually I'd even advocate for defaulting to false here. Imho the only module that should open ports opt-out is openssh. Maybe you could add a second commit defaulting to false, so we can backport only the first commit?
