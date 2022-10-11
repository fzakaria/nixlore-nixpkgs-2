From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/chisel-server: add module
Date: Tue, 11 Oct 2022 20:24:52 +0000
Message-ID: <193553.rc992746672@nixpkgs.nixlore.dev>
In-Reply-To: <193553.patch.02c199b70f6f@nixpkgs.nixlore.dev>
References: <193553@nixpkgs.nixlore.dev> <193553.patch.02c199b70f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193553#discussion_r992746672
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/chisel-server.nix b/nixos/modules/services/networking/chisel-server.nix
> @@ -0,0 +1,99 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +      };
> +    };
> +  };
> +
> +  config = {
> +    systemd.services.chisel-server = mkIf cfg.enable {

I would prefer it if the `mkIf cfg.enable` was one line above, after `config =`
