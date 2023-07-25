From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: obey system's networking.proxy settings.
Date: Tue, 25 Jul 2023 01:10:29 +0000
Message-ID: <207896.rc1272894843@nixpkgs.nixlore.dev>
In-Reply-To: <207896.rc1098112972@nixpkgs.nixlore.dev>
References: <207896@nixpkgs.nixlore.dev> <207896.rc1098112972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207896#discussion_r1272894843
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -61,12 +61,11 @@ in {
>          pkgs.procps     # for collecting running services (opt-in feature)
>          pkgs.glibc      # for `getent` to look up user shells
>        ];
> -      serviceConfig.Environment = [
> -        "PORT=${toString cfg.port}"
> -        ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
> -      ] ++ (lib.optionals (cfg.permitCertUid != null) [

I'm curious to know too !
