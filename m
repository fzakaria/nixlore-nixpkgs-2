From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Fri, 19 Feb 2021 13:20:58 +0000
Message-ID: <113620.rc579179789@nixpkgs.nixlore.dev>
In-Reply-To: <113620.patch.c026da405631@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.patch.c026da405631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r579179789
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

Given your unit is mostly a copy+paste of the [upstream unit](https://github.com/witten/borgmatic/blob/master/sample/systemd/borgmatic.service) I wonder if you're better off just utilizing the upstream unit from the package, via `systemd.packages = [ pkgs.borgmatic ];`and then adding any customization as needed... :thinking:
