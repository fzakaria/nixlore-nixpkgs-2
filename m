From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rainloop service: init
Date: Fri, 11 Sep 2020 15:02:28 +0000
Message-ID: <97272.rc487105833@nixpkgs.nixlore.dev>
In-Reply-To: <97272.patch.4469fa8643de@nixpkgs.nixlore.dev>
References: <97272@nixpkgs.nixlore.dev> <97272.patch.4469fa8643de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97272#discussion_r487105833
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rainloop.nix b/nixos/modules/services/mail/rainloop.nix
> @@ -0,0 +1,110 @@
> [...]
> +    c = mapAttrsToList instance cfg;
> +  in mkIf (cfg != { }) {
> +    system.activationScripts.rainloop = {
> +      deps = [];
> +      text = ''
> +        ${pkgs.coreutils}/bin/mkdir -p /var/lib/rainloop
> +        ${pkgs.coreutils}/bin/chmod 755 /var/lib/rainloop
> +      '';

How about `systemd.tmpfiles.rules`?
