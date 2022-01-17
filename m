From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Mon, 17 Jan 2022 12:37:21 +0000
Message-ID: <155252.rc785962474@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785487143@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785487143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785962474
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

Okay, thank you all for your comments! Then I propose that we keep it as it is currently, but I'll add a short paragraph that our build does not support redis.
