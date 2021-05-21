From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 15:31:24 +0000
Message-ID: <123828.rc637011714@nixpkgs.nixlore.dev>
In-Reply-To: <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r637011714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,106 @@
> [...]
> +        };
> +        serviceConfig = {
> +          ExecStart   = "${solanum}/bin/solanum -foreground -logfile /dev/stdout -configfile ${configFile} -pidfile /run/solanum/ircd.pid";
> +          DynamicUser = true;
> +          User = "solanum";
> +          StateDirectory = "solanum";
> +          RuntimeDirectory = "solanum";
> +          LogsDirectory = "solanum";

I wonder whether we need the `LogsDirectory` after all, since we pass it to `/dev/stdout` in `ExecStart`.
