From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Wed, 04 Oct 2023 08:04:34 +0000
Message-ID: <258680.rc1345376068@nixpkgs.nixlore.dev>
In-Reply-To: <258680.patch.6c5ab28fcee3@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev> <258680.patch.6c5ab28fcee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#discussion_r1345376068
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bcg.nix b/nixos/modules/services/misc/bcg.nix
> @@ -159,7 +159,7 @@ in
>      in {
>        description = "BigClown Gateway";
>        wantedBy = [ "multi-user.target" ];
> -      wants = mkIf config.services.mosquitto.enable [ "mosquitto.service" ];
> +      wants = mkMerge [ [ "network-online.target" ] (mkIf config.services.mosquitto.enable [ "mosquitto.service" ]) ];

Can't this just be a `["network-online.target"] + lib.optional config.services.mosquitto.enable "mosquitto.service";`?
