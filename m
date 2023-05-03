From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Wed, 03 May 2023 23:06:41 +0000
Message-ID: <98917.rc1184387744@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r1184387744
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ##### implementation
> +  config = mkIf cfg.enable {
> +    assertions = [{
> +      assertion = cfg.octoprintIntegration -> config.services.octoprint.enable;
> +      message = "Option klipper.octoprintIntegration requires Octoprint to be enabled on this system. Please enable services.octoprint to use it.";
> +    }];
> +
> +    environment.etc."klipper.cfg".source = format.generate "klipper.cfg" cfg.settings;

I know I'm several years late, but why are we putting the klipper.cfg in /etc? We later pass the path to klipper, which means it shouldn't need to be in /etc?
