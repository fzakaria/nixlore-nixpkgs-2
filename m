From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pdns-recursor: use upstream systemd unit
Date: Sat, 17 Oct 2020 23:21:18 +0000
Message-ID: <100892.rc506994482@nixpkgs.nixlore.dev>
In-Reply-To: <100892.rc506993673@nixpkgs.nixlore.dev>
References: <100892@nixpkgs.nixlore.dev> <100892.rc506993673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100892#discussion_r506994482
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -172,46 +169,26 @@ in {
>        dnssec           = cfg.dnssecValidation;
>        serve-rfc1918    = cfg.serveRFC1918;
>        lua-config-file  = pkgs.writeText "recursor.lua" cfg.luaConfig;
> -

The upstream unit passes these options as command line arguments, not in the settings file. I assume upstream passes these 4 options (`daemon`, `write-pid`, `disable-syslog`, and `log-timestamp`) as command line arguments because with `systemd` these are really the only values that make practical sense :man_shrugging:
