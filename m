From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Fri, 07 Jul 2023 15:41:10 +0000
Message-ID: <241528.rc1256027203@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1256027203
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,106 @@
> [...]
> +        DIRENV_CONFIG = "/etc/direnv";
> +        DIRENV_LOG_FORMAT = lib.mkIf cfg.silent "";
> +      };
> +
> +      etc = {
> +        "direnv/direnvrc".text = ''
> +          #Load nix-direnv
> +          source ${pkgs.nix-direnv}/share/nix-direnv/direnvrc

Maybe we should also let `nix-direnv` be configured in the options ? WDYT?

Something like:

```nix
package-nix-direnv = lib.mkPackageOptionMD pkgs "nix-direnv" {};
```
