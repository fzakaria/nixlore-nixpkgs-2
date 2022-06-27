From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgraph: add module
Date: Mon, 27 Jun 2022 11:16:27 +0000
Message-ID: <179186.rc907269202@nixpkgs.nixlore.dev>
In-Reply-To: <179186.patch.aed8146ac7d7@nixpkgs.nixlore.dev>
References: <179186@nixpkgs.nixlore.dev> <179186.patch.aed8146ac7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179186#discussion_r907269202
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/dgraph.nix b/nixos/modules/services/databases/dgraph.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +      serviceConfig = {
> +        StateDirectory = "dgraph-alpha";
> +        WorkingDirectory = "/var/lib/dgraph-alpha";
> +        DynamicUser = true;
> +        ExecStart = "${dgraphWithNode}/bin/dgraph alpha --config ${configFile} --my ${cfg.alpha.host}:${toString cfg.alpha.port} --zero ${cfg.zero.host}:${toString cfg.zero.port}";
> +        ExecStop = ''
> +          ${pkgs.curl} --data "mutation { shutdown { response { message code } } }" \

Haven't verified, but shouldn't this be {pkgs.curl}/bin/curl?
