From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: change timer wantedBy to timers.target & add snapshotOnBoot
Date: Tue, 07 Sep 2021 20:14:58 +0000
Message-ID: <136925.rc703799923@nixpkgs.nixlore.dev>
In-Reply-To: <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
References: <136925@nixpkgs.nixlore.dev> <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136925#discussion_r703799923
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -155,10 +163,25 @@ in
> [...]
> +      description = "Take snapper snapshot of root on boot";
> +      inherit documentation;
> +      serviceConfig.ExecStart = "${pkgs.snapper}/bin/snapper --config root create --cleanup-algorithm number --description boot";
> +      serviceConfig.type = "oneshot";
> +      unitConfig.ConditionPathExists = "/etc/snapper/configs/root";
> +    };
> +
> +    systemd.timers.snapper-boot = lib.optionalAttrs cfg.snapshotOnBoot {

All services should depend `local-fs.target` to ensure the file system is actually mounted?
