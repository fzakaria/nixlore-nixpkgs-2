From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 21:13:56 +0000
Message-ID: <253022.rc1314317509@nixpkgs.nixlore.dev>
In-Reply-To: <253022.patch.8843d6762f5c@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.patch.8843d6762f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314317509
X-GitHub-Login: happysalada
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

more of a question than anything here.
it's good that we leave the choice of the user to open the required ports for the mail server to work. Should we add a warning in case the required ports are not open ?
