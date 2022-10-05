From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tmate-ssh-server: init module
Date: Wed, 05 Oct 2022 08:46:46 +0000
Message-ID: <192270.rc987681550@nixpkgs.nixlore.dev>
In-Reply-To: <192270.rc987435556@nixpkgs.nixlore.dev>
References: <192270@nixpkgs.nixlore.dev> <192270.rc987435556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192270#discussion_r987681550
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tmate-ssh-server.nix b/nixos/modules/services/networking/tmate-ssh-server.nix
> @@ -0,0 +1,122 @@
> [...]
> +      description = mdDoc "Directory containing ssh keys, defaulting to auto-generation";
> +      default = null;
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    networking.firewall.allowedTCPPorts = if cfg.openFirewall then [ cfg.port ] else [ ];

Thanks for the suggestion, I find it more readable.
