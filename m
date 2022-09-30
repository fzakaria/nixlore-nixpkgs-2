From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tmate-ssh-server: init module
Date: Fri, 30 Sep 2022 11:04:11 +0000
Message-ID: <192270.rc984476833@nixpkgs.nixlore.dev>
In-Reply-To: <192270.patch.3ded2110c110@nixpkgs.nixlore.dev>
References: <192270@nixpkgs.nixlore.dev> <192270.patch.3ded2110c110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192270#discussion_r984476833
X-GitHub-Login: aanderse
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

Please guard this behind an `openFirewall` option.
