From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Sat, 10 Oct 2020 20:53:41 +0000
Message-ID: <99019.rc502831182@nixpkgs.nixlore.dev>
In-Reply-To: <99019.rc502305809@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev> <99019.rc502305809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#discussion_r502831182
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -114,7 +123,7 @@ in {
>        partOf = [ "graphical-session.target" ];
>        serviceConfig = {
>          ExecStart = ''
> -          ${cfg.package}/bin/redshift \
> +          ${cfg.package}${cfg.executable} \

I'm going to resolve these threads and not apply them for the reason @Infinisil mentioned. I think that having only one way to change the package and one way to change the executable seems like the best approach here.
