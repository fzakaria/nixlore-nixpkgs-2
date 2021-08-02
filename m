From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 20:34:03 +0000
Message-ID: <132407.rc681253105@nixpkgs.nixlore.dev>
In-Reply-To: <132407.rc680948550@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev> <132407.rc680948550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#discussion_r681253105
X-GitHub-Login: aanderse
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

I mostly meant they run different commands... but yeah @Artturin has a great point there :+1:
