From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Thu, 30 Sep 2021 10:02:19 +0000
Message-ID: <139948.rc719254076@nixpkgs.nixlore.dev>
In-Reply-To: <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r719254076
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +  # Allow overriding leaves of the default config despite types.attrs not doing any merging.
> +  jibriConfig = recursiveUpdate defaultJibriConfig cfg.config;
> +  configFile = pkgs.writeText "jibri.conf" (toHOCON { jibri = jibriConfig; });
> +in
> +{
> +  options.services.jibri = with types; {
> +    enable = mkEnableOption "Jitsi BRoadcasting Infrastructure";
> +    config = mkOption {

We generally call this `settings`.
