From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Fri, 09 Oct 2020 21:53:27 +0000
Message-ID: <99019.rc502685954@nixpkgs.nixlore.dev>
In-Reply-To: <99019.rc502305809@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev> <99019.rc502305809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#discussion_r502685954
X-GitHub-Login: infinisil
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

I don't think we should do this, because then you have two different ways of specifying a different package, either with `package = pkgs.myRedshift` or `executable = "${pkgs.myRedshift}/bin/redshift`, however if a user only sets `executable` and not `package`, the redshift version that gets installed into `systemPackages` won't be correct, since that still refers to the default `package`.

This is not a problem with the current state of the PR.
