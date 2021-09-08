From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Wed, 08 Sep 2021 07:16:56 +0000
Message-ID: <136233.rc704119018@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc703900267@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc703900267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r704119018
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.owncast = {
> +      wantedBy = [ "network.target" ];
> +      preStart = ''

First of all:
Thank you for the suggestions!
I will take myself some time for them in the evening.

Unfortunally, I haven't found a way arround the preStart script by myself. I'm open to suggestions!

The application creates a static & webroot folder, BUT: some essential files are missing when doing so -> the application crashes.
When copying those folders from the source folder, everything works great.
