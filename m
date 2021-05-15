From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Sat, 15 May 2021 12:44:12 +0000
Message-ID: <122822.rc632944983@nixpkgs.nixlore.dev>
In-Reply-To: <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r632944983
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ackee.nix b/nixos/modules/services/web-apps/ackee.nix
> @@ -0,0 +1,135 @@
> [...]
> +  cfg = config.services.ackee;
> +  settings = cfg.defaultSettings // cfg.settings;
> +in
> +{
> +  options.services.ackee = {
> +    enable = mkEnableOption "the Ackee analytics tool";
> +
> +    defaultSettings = mkOption {

You don't need this. Use the `settings` option and within `config` you can set default values with `mkDefault` which the sysadmin is free to override.
