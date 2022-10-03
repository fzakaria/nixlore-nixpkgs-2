From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tmate-ssh-server: init module
Date: Mon, 03 Oct 2022 17:43:30 +0000
Message-ID: <192270.rc986062544@nixpkgs.nixlore.dev>
In-Reply-To: <192270.rc984476833@nixpkgs.nixlore.dev>
References: <192270@nixpkgs.nixlore.dev> <192270.rc984476833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192270#discussion_r986062544
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tmate-ssh-server.nix b/nixos/modules/services/networking/tmate-ssh-server.nix
> @@ -0,0 +1,110 @@
> [...]
> +      type = with types; nullOr str;
> +      description = mdDoc "Directory containing ssh keys, defaulting to auto-generation";
> +      default = null;
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = [ cfg.port ];

Added in https://github.com/NixOS/nixpkgs/pull/192270/commits/0844d23e6f507ecea507f04f9f5f383bd62f1f56
