From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 14:02:22 +0000
Message-ID: <124181.rc637968067@nixpkgs.nixlore.dev>
In-Reply-To: <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r637968067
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

Does the package contain any `systemd` units, or explain how the software should be run? As is this still run the software as the `root` user - something we're generally not fond of in NixOS, especially when it is proprietary software.
