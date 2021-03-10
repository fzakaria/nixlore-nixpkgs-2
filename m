From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Wed, 10 Mar 2021 17:12:24 +0000
Message-ID: <113620.rc591711381@nixpkgs.nixlore.dev>
In-Reply-To: <113620.rc579179789@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.rc579179789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r591711381
X-GitHub-Login: Ekleog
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

I'm not going to relitigate this because it'd be awful for the contributing process, but IMO it'd have been better to keep the manually-handled service and replace the `environment.etc` usage by the `-c` command-line flag to borgmatic: the fewer things in `/etc`, the more self-contained the modules are, the more hope we can have for things like monadic modules.

Now well it's something that'll probably not come for a while so let's just land, but I wanted to say this before, so we can discuss it (here or on #nixos-dev maybe?) :)
