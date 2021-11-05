From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 14:26:40 +0000
Message-ID: <141650.rc743707961@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc742955929@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc742955929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743707961
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +            "--content '${cfg.contentDir}'"
> +            "--certs ${cfg.certificatesDir}"
> +            addresses
> +            (optionalString (cfg.hostnames != []) hostnames)
> +            (optionalString (cfg.language != null) "--lang '${cfg.language}'")
> +            (optionalString cfg.onlyTls_1_3 "--only-tls13")
> +            cfg.extraCommandLine
> +          ])}";

oooh I see, I was putting it in `serviceConfig`

It's fairly cleaned up at this point though, is there much benefit moving between `ExecStart` & `script` ?

I can even move the args to a var and have the exec line be `ExecStart="${cfg.package}/bin/agate ${args}";`
