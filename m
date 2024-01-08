From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Mon, 08 Jan 2024 19:48:50 +0000
Message-ID: <247256.rc1445253461@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1444284057@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1444284057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1445253461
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

I patched all config files I found to reference the absolute paths but still sesman was complaining about /etc/xrdp/sesman.ini is missing.
