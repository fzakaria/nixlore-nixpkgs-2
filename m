From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 00:57:05 +0000
Message-ID: <119132.rc611273600@nixpkgs.nixlore.dev>
In-Reply-To: <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611273600
X-GitHub-Login: happysalada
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

instead of setting it WITH systemd services (is what I think you meant)

So the idea behind the laucher is that the user can start the program on their own, correct? I don't have an opinion on that per se, but do you foresee a use case where the user will have to do this?
I thought that the purpose of the service was to abstract that away from the user. So that he would only have to do systemctl start/stop. Just curious if you had something in mind that I don't see here.
