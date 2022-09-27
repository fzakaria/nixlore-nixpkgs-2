From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Tue, 27 Sep 2022 15:04:21 +0000
Message-ID: <189176.rc981367593@nixpkgs.nixlore.dev>
In-Reply-To: <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r981367593
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -118,23 +118,52 @@ let
> [...]
> +          moved.
> +          See [documentation](https://www.wireguard.com/netns/).
> +        '';
> +      };
> +
> +      fwMark = mkOption {
> +        default = null;
> +        type = with types; nullOr string;

```suggestion
        type = with types; nullOr str;
```

Deprecated

https://github.com/NixOS/nixpkgs/blob/47c64258915295fb3d720b151574b2ecab2e79ec/lib/types.nix#L438
