From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Mon, 02 Aug 2021 12:40:03 +0000
Message-ID: <132319.rc680936043@nixpkgs.nixlore.dev>
In-Reply-To: <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r680936043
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

Better to set this under `config`. If the sysadmin specifies any value under `default` them all default values will be lost.
