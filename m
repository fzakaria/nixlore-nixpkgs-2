From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/flakeAutoUpgrade: init
Date: Sun, 15 Dec 2024 15:52:25 +0000
Message-ID: <229085.rc1885747061@nixpkgs.nixlore.dev>
In-Reply-To: <229085.rc1879564714@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev> <229085.rc1879564714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085#discussion_r1885747061
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
> @@ -0,0 +1,295 @@
> [...]
> +        RandomizedDelaySec = cfg.randomizedDelaySec;
> +        Persistent = cfg.persistent;
> +      };
> +    };
> +in {
> +  options = {
> +
> +    services.flakeAutoUpgrade = mkOption {

This is not the case for example in `borgbackup`. There one can configure multiple jobs for different backups. With `flake-auto-upgrade` one can configure multiple repos to which the commits from the auto upgrade can be pushed
