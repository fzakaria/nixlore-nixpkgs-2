From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Tue, 08 Jun 2021 02:13:55 +0000
Message-ID: <124506.rc647059806@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc647055170@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc647055170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r647059806
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,186 @@
> [...]
> +        frrService = service:
> +          let
> +            scfg = cfg.${service};
> +            daemon = daemonName service;
> +          in
> +            nameValuePair daemon ({
> +              wantedBy = [ "multi-user.target" ];
> +              restartTriggers = [ (configFile service) ];

I'll be honest... I've been really busy and didn't even read what this software is... I figured you had it covered, but just wanted to mention the `restartTriggers` bit as most people don't understand the option (it's very complicated and "broken").

`reloadIfChanged` does sound good in that case!

:smile:
