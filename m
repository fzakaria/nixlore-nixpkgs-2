From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Sat, 09 Sep 2023 10:23:36 +0000
Message-ID: <253548.rc1320533549@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320524982@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320524982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1320533549
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ADDRESS = mkDefault cfg.address;
> +    };
> +    systemd.services.rimgo = {
> +      description = "Rimgo";
> +      wantedBy = ["default.target"];
> +      partOf = ["default.target"];
> +      environment = cfg.settings;
> +      serviceConfig.ExecStart = "${cfg.package}/bin/rimgo";

thanks, that's a lot of stuff i don't understand
i think i'm going to test this first
