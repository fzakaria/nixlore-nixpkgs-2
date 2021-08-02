From: "maggicl" <maggicl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 18:26:35 +0000
Message-ID: <132407.rc681182474@nixpkgs.nixlore.dev>
In-Reply-To: <132407.rc680948550@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev> <132407.rc680948550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#discussion_r681182474
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,54 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.etc."autosuspend.conf".source =
> +      settingsFormat.generate "autosuspend-conf.ini" cfg.settings;
> +
> +    environment.etc."autosuspend-logging.conf".source =
> +      settingsFormat.generate "autosuspend-logging-conf.ini" cfg.loggingSettings;
> +
> +    systemd.services.autosuspend = {

Absolutely none. I thought using system.services would have been more appropriate than using the original file. I wouldn't know how to simply import the upstream unit file, though I'm definitely a newbie at this.
