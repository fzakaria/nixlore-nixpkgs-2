From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Tue, 26 Jul 2022 23:24:00 +0000
Message-ID: <182382.rc930490660@nixpkgs.nixlore.dev>
In-Reply-To: <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r930490660
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -0,0 +1,280 @@
> [...]
> +in
> +{
> +  options.services.portunus = {
> +    enable = mkEnableOption "Portunus, a self-contained user/group management and authentication service";
> +
> +    domain = mkOption {
> +      type = types.str;
> +      default = "";

Why this `default` if the option must be set anyway? Remove this `default` and the associated assertion can go as well.
