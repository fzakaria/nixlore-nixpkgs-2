From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Sun, 16 Oct 2022 00:42:22 +0000
Message-ID: <195735.rc996370799@nixpkgs.nixlore.dev>
In-Reply-To: <195735.patch.16b789287654@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev> <195735.patch.16b789287654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#discussion_r996370799
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -0,0 +1,194 @@
> [...]
> +        default = "nat64";
> +        description = lib.mdDoc "Name of the nat64 tun device";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.network = {

`networking.interfaces` should be used as it is backend agnostic and more future proof.
