From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 23:14:28 +0000
Message-ID: <253022.rc1314331559@nixpkgs.nixlore.dev>
In-Reply-To: <253022.rc1314317509@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.rc1314317509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314331559
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -0,0 +1,104 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.stalwart-mail;
> +  configFormat = pkgs.formats.toml { };
> +  configFile = configFormat.generate "stalwart-mail.toml" cfg.settings;
> +  dataDir = "/var/lib/stalwart-mail";
> +

There is no way to predict what the users want here: maybe keep an unauthenticated message submission port locally, or have another service only exposed to some VPN interface and so on.

Most other modules seem to leave it to the user to open firewall ports separately too.
