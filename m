From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Mon, 08 Jan 2024 08:31:08 +0000
Message-ID: <247256.rc1444284057@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1444284057
X-GitHub-Login: chvp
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

Why are we adding stuff to `/etc`? I have a PR in https://github.com/NixOS/nixpkgs/pull/278541 fixing chansrv to work with the usual NixOS file locations, if it's just for that.
