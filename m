From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 08:47:52 +0000
Message-ID: <119132.rc611441018@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611273600@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611273600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611441018
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,353 @@
> [...]
> +  group = "mobilizon";
> +
> +  settingsFormat = pkgs.formats.elixirConf { };
> +
> +  configFile = settingsFormat.generate "mobilizon-config.exs" cfg.settings;
> +
> +  # Make a package containing launchers with the correct envirenment, instead of
> +  # setting it systemd services, so that the user can also use them without troubles

> instead of setting it WITH systemd services (is what I think you meant)

:+1: 

> So the idea behind the laucher is that the user can start the program on their own, correct? I don't have an opinion on that per se, but do you foresee a use case where the user will have to do this?
> I thought that the purpose of the service was to abstract that away from the user. So that he would only have to do systemctl start/stop. Just curious if you had something in mind that I don't see here.

These launchers are both used in the systemd service, and installed in the environment, but the reason I put them in the environment is not for the user to start it by themselves, but because the `mobilizon` command provides a `remote` subcommand which allows the user to drop an Elixir shell into a running Mobilizon instance, which is very useful for debugging / interacting with Mobilizon (in fact, I already used it several types to look at the effective configuration). It also provides the `mobilizon_ctl`  command which allows the user to rollback database migrations, and manage users in case the instance is invite only, among [other things](https://docs.joinmobilizon.org/administration/CLI%20tasks/).


> Just an additional thought here, won't they be needing RELEASE_TMP in order to run it themselves?

Good catch, it's probably better to set it here
