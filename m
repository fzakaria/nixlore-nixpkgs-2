From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Sat, 08 Jun 2024 19:44:37 +0000
Message-ID: <200654.rc1632097938@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1632097938
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,30 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        ExecStart = "${cfg.package}/bin/playerctld";
> +      };
> +    };
> +  };
> +
> +  meta = { maintainers = with lib.maintainers; [ aacebedo ]; };

Use `meta.maintainers` please.

I would also argue that `with` should also be avoided here, since there is only one maintainer. But I'm not 100% sure since `with` is used in most places anyway, though I doubt that it's with good reason.
