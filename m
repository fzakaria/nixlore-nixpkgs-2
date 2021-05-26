From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 09:54:50 +0000
Message-ID: <124435.rc639575634@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639265488@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639265488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639575634
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +  format = pkgs.formats.toml {};
> +  namespacedSettings.global = cfg.settings;
> +  configFile = format.generate "conduit.toml" namespacedSettings;
> +in
> +  {
> +    options.services.conduit = {
> +      enable = mkEnableOption "conduit";
> +      iHaveReadTheFederationWarning = mkOption {

The plan is to deprecate that option with a note as usual.
