From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Mon, 13 Dec 2021 22:04:16 +0000
Message-ID: <150548.rc768157466@nixpkgs.nixlore.dev>
In-Reply-To: <150548.patch.4909a1558256@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.patch.4909a1558256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r768157466
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -0,0 +1,36 @@
> [...]
> +          The wireplumber derivation to use.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.pipewire.media-session.enable = false;

there (probably?) should be an assertion to prevent mixing the two session managers
