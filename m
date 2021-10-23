From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 23 Oct 2021 06:59:57 +0000
Message-ID: <119110.rc734934990@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc734920974@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc734920974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r734934990
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,444 @@
> [...]
> +
> +let
> +  cfg = config.services.peertube;
> +
> +  settingsFormat = pkgs.formats.json {};
> +  configFile = settingsFormat.generate "production.json" cfg.settings;
> +
> +  env = {

This `env` used on script `peertube-env`.
Required to run commands from user peertube.
Example:
```
sudo su - peertube -s /bin/sh -c "peertube-env npm run parse-log -- --level info"
sudo su - peertube -s /bin/sh -c "peertube-env npm run regenerate-thumbnails"
sudo su - peertube -s /bin/sh -c "peertube-env npm run plugin:install -- --npm-name peertube-plugin-livechat"
sudo su - peertube -s /bin/sh -c "peertube-env npm run plugin:uninstall -- --npm-name peertube-plugin-livechat"
```
