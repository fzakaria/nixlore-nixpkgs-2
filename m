From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Wed, 10 May 2023 09:01:38 +0000
Message-ID: <230550.rc1189584194@nixpkgs.nixlore.dev>
In-Reply-To: <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1189584194
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -0,0 +1,95 @@
> [...]
> +        # Note: it's important to set this for nix-store, because it wants to use
> +        # $HOME in order to use a temporary cache dir. bizarre failures will occur
> +        # otherwise
> +        HOME = "/run/harmonia";
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = "${config.services.harmonia.package}/bin/harmonia";

```suggestion
        ExecStart = lib.getExe cfg.package;
        
```
