From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 00:00:05 +0000
Message-ID: <109393.rc564124135@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564124135
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,78 @@
> [...]
> +          "${pkgs.bee-clef}/share/bee-clef/clef-service stop"
> +        ];
> +        # NOTE this would create the dir with the wrong permissions
> +        #StateDirectory = "${cfg.data-dir}";
> +      };
> +
> +      # NOTE for now nothing is installed into /etc/bee-clef/. the config files are used as read-only from the package.
> +      preStart = with cfg; ''

Personally I find the `with cfg;` bit confusing... you don't gain much, I think it might be best to leave as `${cfg.data-dir}`... but that is just my opinion - feel free to entirely disregard this comment :+1:
