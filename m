From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Wed, 10 Mar 2021 18:32:16 +0000
Message-ID: <113620.rc591770327@nixpkgs.nixlore.dev>
In-Reply-To: <113620.rc579179789@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.rc579179789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r591770327
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.borgmatic ];
> +
> +    environment.etc."borgmatic/config.yaml".source = cfgfile;
> +
> +    systemd.services.borgmatic = {

As discussed in #nixos-dev we can use the upstream units via `systemd.packages` and override the `ExecStart` line to provide a custom path (ie. something in the nix store) for configuration files. This allows us to use upstream units all while keeping configuration out of `/etc`, keeping the hope of monadic modules alive.
