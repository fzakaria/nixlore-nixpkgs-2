From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Thu, 08 Oct 2020 07:35:40 +0000
Message-ID: <98917.rc501507592@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r501507592
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,59 @@
> [...]
> +    };
> +  };
> +
> +  ##### implementation
> +  config = mkIf cfg.enable {
> +    assertions = [{
> +      assertion = cfg.octoprintIntegration -> config.services.octoprint.enable;
> +      message = "Option services.klipper.octoprintIntegration requires services.octoprint.";

Maybe write that octoprint must be enabled  and then the options name.

Also does this support octoprint from another machine?
