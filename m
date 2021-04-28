From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Wed, 28 Apr 2021 18:49:29 +0000
Message-ID: <120568.rc622450315@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc621732020@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc621732020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r622450315
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ++ optional cfg.verbose "--verbose");
> +
> +in
> +{
> +  options.services.adguardhome = with types; {
> +    enable = mkEnableOption "AdGuard Home network-wide ad blocker";
> +
> +    confFile = mkOption {

`DynamicUser` works! What do you think should remain configurable when using it? In my view `host` and `port` are the essentials, `pidFile` could just be set to `/run/AdGuardHome/AdGuardHome.pid` (I can't see a strong case as to the need to disable it), and logs could always be to stdout?

There could be an `extraArgs` flag, allowing verbose logs if a user needs it and supplying an escape hatch for future command-line options.
