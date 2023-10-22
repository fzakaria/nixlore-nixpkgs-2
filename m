From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sun, 22 Oct 2023 19:22:08 +0000
Message-ID: <245394.rc1367956834@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1367956834
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -1066,10 +1064,11 @@ in
> [...]
> -      extraServices.gitsrht-api = {
> -        serviceConfig.Restart = "always";
> -        serviceConfig.RestartSec = "5s";
> -        serviceConfig.ExecStart = "${pkgs.sourcehut.gitsrht}/bin/gitsrht-api -b ${cfg.listenAddress}:${toString (cfg.git.port + 100)}";
> +      extraServices.gitsrht-api.serviceConfig = {
> +        Restart = "always";
> +        RestartSec = "5s";
> +        ExecStart = "${pkgs.sourcehut.gitsrht}/bin/gitsrht-api -b ${cfg.listenAddress}:${toString (cfg.git.port + 100)}";



```suggestion
        ExecStart = "${pkgs.sourcehut.gitsrht}/bin/gitsrht-api -b ${cfg.settings."git.sr.ht".api-origin}";
```
