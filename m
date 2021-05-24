From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:56:06 +0000
Message-ID: <124181.rc638121973@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc637968067@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc637968067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638121973
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sdrplay.nix b/nixos/modules/services/misc/sdrplay.nix
> @@ -0,0 +1,15 @@
> [...]
> +with lib;
> +{
> +  options.services.sdrplay_api = {
> +    enable = mkEnableOption "SDRPlay API service";
> +  };
> +
> +  config = mkIf config.services.sdrplay_api.enable {
> +    systemd.services.sdrplay_api = {

Looks awesome! Bonus points awarded for use of `DynamicUser` 🎉
