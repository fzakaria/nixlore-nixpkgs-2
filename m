From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Fri, 09 Oct 2020 05:34:38 +0000
Message-ID: <98917.rc502198330@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc501507592@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc501507592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r502198330
X-GitHub-Login: lovesegfault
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

It does not, they must be running on the same machine. The way klipper works is by exposing a faux pts in `/run/klipper/tty` which octoprint controls as if it were the printer controller. Klipper then performs most of the complex computations (microstepping, etc) and sends dump position data to the actual printer controller.

I rephrased the assertion.
