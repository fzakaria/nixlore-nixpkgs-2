From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `wait-online` options
Date: Tue, 29 Mar 2022 08:15:28 +0000
Message-ID: <166142.rc837185568@nixpkgs.nixlore.dev>
In-Reply-To: <166142.rc836924920@nixpkgs.nixlore.dev>
References: <166142@nixpkgs.nixlore.dev> <166142.rc836924920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166142#discussion_r837185568
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1749,6 +1791,11 @@ in
>      {
>        systemd.network.units = mapAttrs' (n: v: nameValuePair "${n}.link" (linkToUnit n v)) cfg.links;
>        environment.etc = unitFiles;
> +
> +      systemd.network.wait-online.extraArgs =
> +        [ "--timeout=${toString cfg.wait-online.timeout}" ]
> +        ++ optional cfg.wait-online.anyInterface "--any"
> +        ++ map (i: "--ignore=${escapeShellArg i}") cfg.wait-online.ignoredInterfaces;

Indeed
