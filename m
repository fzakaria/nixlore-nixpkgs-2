From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 05 Jun 2021 15:45:13 +0000
Message-ID: <113244.rc646005141@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r646005141
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/lists.nix b/nixos/modules/services/misc/sourcehut/lists.nix
> @@ -0,0 +1,186 @@
> [...]
> +        listssrht = import ./service.nix { inherit config pkgs lib; } scfg drv iniKey {
> +          after = [ "postgresql.service" "network.target" ];
> +          requires = [ "postgresql.service" ];
> +          wantedBy = [ "multi-user.target" ];
> +
> +          description = "lists.sr.ht website service";
> +
> +          script = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";

It would be better to use `serviceConfig.ExecStart` instead to avoid extra `pkgs.writeTextFile` call.
