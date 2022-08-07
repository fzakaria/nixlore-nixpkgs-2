From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Sun, 07 Aug 2022 13:55:51 +0000
Message-ID: <185039.rc939672032@nixpkgs.nixlore.dev>
In-Reply-To: <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r939672032
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +          User = cfg.user;
> +          Group = cfg.group;
> +          Type = "simple";
> +          Restart = "on-failure";
> +          TimeoutSec = 30;
> +          ExecReload = "${pkgs.coreutils}/bin/kill -s HUP $MAINPID";
> +          KillMode = "process";
> +        }

```suggestion
        serviceConfig = mkMerge [
          {
            User = cfg.user;
            Group = cfg.group;
            Type = "simple";
            Restart = "on-failure";
            TimeoutSec = 30;
            ExecReload = "${pkgs.coreutils}/bin/kill -s HUP $MAINPID";
            KillMode = "process";
          }
```
just to make indentation match with the mkIfs
