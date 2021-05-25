From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:05:14 +0000
Message-ID: <124435.rc639265488@nixpkgs.nixlore.dev>
In-Reply-To: <124435.r668441885@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.r668441885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639265488
X-GitHub-Login: piegamesde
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

While I appreciate the intent, Conduit plans to release 1.0 this year. What is your upgrade plan for this option once it's become obsolete?
