From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Sun, 16 Jan 2022 20:10:37 +0000
Message-ID: <155252.rc785488849@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785487143@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785487143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785488849
X-GitHub-Login: iblech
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

Good point! Having a static user is probably better. I'll look into that (but am unsure when I'll have the time, probably not in the next couple days).
