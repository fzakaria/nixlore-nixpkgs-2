From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Wed, 28 Apr 2021 02:39:50 +0000
Message-ID: <120568.rc621767051@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc621732020@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc621732020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r621767051
X-GitHub-Login: aanderse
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

I have briefly read some documentation from upstream and I understand now. This application is definitely an example of an application that should manage its own configuration... **not** NixOS, as you mention.

I would recommend not including this as an option so. You could probably do something really slick with `DynamicUser`, `RuntimeDirectory` (for the `pid` file and `reload`s) and `StateDirectory` as well...
