From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Fri, 09 Oct 2020 09:31:08 +0000
Message-ID: <99019.rc502306333@nixpkgs.nixlore.dev>
In-Reply-To: <99019.rc502305809@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev> <99019.rc502305809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#discussion_r502306333
X-GitHub-Login: rissson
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

This _will_ break compatibility with the old version, so I'm not sure if what I'm proposing is the right way of doing it.
