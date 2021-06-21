From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Mon, 21 Jun 2021 19:40:01 +0000
Message-ID: <127479.rc655655099@nixpkgs.nixlore.dev>
In-Reply-To: <127479.rc654981351@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.rc654981351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r655655099
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -0,0 +1,221 @@
> [...]
> +            description = "Takes BTRFS snapshots and maintains retention policies.";
> +            unitConfig.Documentation = "man:btrbk(1)";
> +            path = [ "/run/wrappers" ] ++ cfg.extraPackages;
> +            serviceConfig = {
> +              User = "btrbk";
> +              Group = "btrbk";
> +              Type = "oneshot";
> +              ExecStart = "${pkgs.btrbk}/bin/btrbk -c /etc/btrbk/${name}.conf run";

It is useful to run btrbk by hand sometimes.
