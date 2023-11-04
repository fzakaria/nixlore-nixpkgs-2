From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Physlock switch branch
Date: Sat, 04 Nov 2023 15:00:18 +0000
Message-ID: <170948.rc1382412682@nixpkgs.nixlore.dev>
In-Reply-To: <170948.patch.a369d0f23e82@nixpkgs.nixlore.dev>
References: <170948@nixpkgs.nixlore.dev> <170948.patch.a369d0f23e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170948#discussion_r1382412682
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/physlock.nix b/nixos/modules/services/security/physlock.nix
> @@ -124,7 +140,11 @@ in
>                  ++ cfg.lockOn.extraTargets;
>          serviceConfig = {
>            Type = "forking";
> -          ExecStart = "${pkgs.physlock}/bin/physlock -d${optionalString cfg.muteKernelMessages "m"}${optionalString cfg.disableSysRq "s"}${optionalString (cfg.lockMessage != "") " -p \"${cfg.lockMessage}\""}";
> +          ExecStart = pkgs.writeScript "start-physlock.sh" ''
> +            #!${pkgs.bash}/bin/bash
> +

```suggestion
```
I would guess this line is unnecessary since you just call the physlock binary without using any shell features, but I didn't test it.
