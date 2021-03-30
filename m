From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 16:55:03 +0000
Message-ID: <113244.rc604271909@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604271909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/dispatch.nix b/nixos/modules/services/misc/sourcehut/dispatch.nix
> @@ -0,0 +1,129 @@
> [...]
> +    systemd = {
> +      tmpfiles.rules = [
> +        "d ${statePath} 0750 ${user} ${user} -"
> +      ];
> +
> +      services.dispatchsrht = import ./service.nix { inherit config pkgs lib; } scfg drv iniKey {
> +        after = [ "postgresql.service" "network.target" ];
> +        requires = [ "postgresql.service" ];

```suggestion
        bindsTo = [ "postgresql.service" ];
```
