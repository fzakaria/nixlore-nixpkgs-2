From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sat, 13 Jan 2024 14:21:29 +0000
Message-ID: <247256.rc1451533613@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1444284057@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1444284057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1451533613
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -90,89 +99,110 @@ in
> [...]
> -        description = "xrdp session manager";
> -        restartIfChanged = false; # do not restart on "nixos-rebuild switch". like "display-manager", it can have many interactive programs as children
> -        serviceConfig = {
> -          ExecStart = "${cfg.package}/bin/xrdp-sesman --nodaemon --config ${cfg.confDir}/sesman.ini";
> -          ExecStop  = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
> +      fonts.enableDefaultPackages = mkDefault true;
> +
> +      environment.etc."xrdp".source = "${confDir}/*";

WIth the default module it seems that something is failing because of 

```
xrdp-sesman[1107]: Can't open config file SHELL=/run/current-system/sw/bin/bash  
```
