From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Sat, 14 Aug 2021 12:49:57 +0000
Message-ID: <132319.rc688927178@nixpkgs.nixlore.dev>
In-Reply-To: <132319.rc680936043@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.rc680936043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r688927178
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +  options = {
> +    services.opensnitch = with lib; {
> +      enable = mkEnableOption "opensnitch";
> +
> +      uiConfig = mkOption {
> +        type = types.attrs;
> +        description = "JSON attribute set for opensnitch-ui config file.";
> +        default = {

There are 2 main ways to do it:
- use the `apply` attribute in `mkOption`
- don't set a `default` in `mkOption`, instead using `config.services.opensnitch.settings`, and use sufficient [hand-waving](https://en.wikipedia.org/wiki/Hand-waving)

Generally speaking, the entire NixOS module system is pretty opaque unless you look at the code anyways, so the second option isn't as bad as it sounds.
