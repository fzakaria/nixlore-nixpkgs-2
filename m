From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Wed, 18 Jan 2023 23:14:30 +0000
Message-ID: <206099.rc1080658133@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1071663561@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1071663561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1080658133
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.goeland;
> +  tomlFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.goeland = {

Great! I didn't catch that, thanks. From here you have 3 options if the user sets the `password` option instead of `password_file`:
- do nothing
- add a warning so the user is reminded it is a really bad idea to add passwords to the nix store
- add an assertion to prevent the user from setting a password insisting they use `password_file` instead
