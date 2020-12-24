From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:05:26 +0000
Message-ID: <107505.rc548539342@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.4b6a6c8ab87e@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.4b6a6c8ab87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548539342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hitide.nix b/nixos/modules/services/web-apps/hitide.nix
> @@ -0,0 +1,53 @@
> [...]
> +      default = 4333;
> +      type = types.int;
> +      description = "Port number to bind to";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.hitide = {

Would you consider submitting a change upstream to include a `systemd` unit in their repo? If so, we could eventually (mostly) drop the unit from nixpkgs an utilize `systemd.packages = [ pkgs.hitide ];`. If you're up for that full bonus points will be awarded :tada:
