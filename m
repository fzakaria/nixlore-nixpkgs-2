From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improved error message on disabling NSS modules when disabling nscd
Date: Sat, 03 Apr 2021 15:46:03 +0000
Message-ID: <118387.rc606678768@nixpkgs.nixlore.dev>
In-Reply-To: <118387.patch.5610ff5ba1cb@nixpkgs.nixlore.dev>
References: <118387@nixpkgs.nixlore.dev> <118387.patch.5610ff5ba1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118387#discussion_r606678768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -95,11 +95,8 @@ with lib;
> [...]
>      assertions = [
>        {
> -        # Prevent users from disabling nscd, with nssModules being set.
> -        # If disabling nscd is really necessary, it's still possible to opt out
> -        # by forcing config.system.nssModules to [].
>          assertion = config.system.nssModules.path != "" -> config.services.nscd.enable;
> -        message = "Loading NSS modules from system.nssModules (${config.system.nssModules.path}), requires services.nscd.enable being set to true.";
> +        message = "Loading NSS modules from system.nssModules (${config.system.nssModules.path}), requires services.nscd.enable being set to true. If disabling nscd is really necessary, it is possible to disable loading NSS modules by setting `system.nssModules = lib.mkForce []; in your configuration.nix`.";

Please add a linebreak in here.
