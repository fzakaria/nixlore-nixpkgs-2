From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 17:51:09 +0000
Message-ID: <128189.rc659204515@nixpkgs.nixlore.dev>
In-Reply-To: <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659204515
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +        optionalAttrs cfg.jetstream { store_dir = mkDefault cfg.dataDir; };
> +    };
> +
> +    systemd.services.nats = {
> +      description = "NATS messaging system";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      restartTriggers = [ confFile ];

This is redundant because `confFile` is already mentioned in `ExecStart`.

`restartTriggers` is not well documented or understood in NixOS. It actually doesn't do **anything** directly, other than add text to your `.service` file. The idea is that if you add `confFile` to your service file every time the contents of `confFile` changes so will the path in the nix store, so when you activate your new generation NixOS will know to restart the service.
