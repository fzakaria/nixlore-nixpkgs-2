From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Sun, 16 Jan 2022 19:53:29 +0000
Message-ID: <155252.rc785487143@nixpkgs.nixlore.dev>
In-Reply-To: <155252.patch.92eb5bc48e8c@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.patch.92eb5bc48e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785487143
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ethercalc.nix b/nixos/modules/services/web-apps/ethercalc.nix
> @@ -0,0 +1,47 @@
> [...]
> +      description = "Ethercalc service";
> +      wantedBy    = [ "multi-user.target" ];
> +      after       = [ "network.target" ];
> +      serviceConfig = {
> +        DynamicUser    =   true;
> +        ExecStart        = "${cfg.package}/bin/ethercalc --host ${cfg.host} --port ${toString cfg.port}";
> +        Restart          = "always";
> +        StateDirectory   = "ethercalc";

how much state does this hold? the chowning required by `DynamicUser` can get expensive if there's a lot of files in there.
