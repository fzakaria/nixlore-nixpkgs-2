From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp-ams: init at 2.8.3
Date: Thu, 06 Jan 2022 11:07:43 +0000
Message-ID: <129423.rc779471418@nixpkgs.nixlore.dev>
In-Reply-To: <129423.patch.c329de75e267@nixpkgs.nixlore.dev>
References: <129423@nixpkgs.nixlore.dev> <129423.patch.c329de75e267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129423#discussion_r779471418
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hp-ams.nix b/nixos/modules/services/hardware/hp-ams.nix
> @@ -0,0 +1,97 @@
> [...]
> +        ];
> +        SystemCallArchitectures = "native";
> +        SystemCallErrorNumber = "EPERM";
> +      };
> +    };
> +
> +    # fake this for amsHelper, otherwise it will segfault
> +    environment.etc."debian_version".text = "10.9";

Instead of adding this to `/etc/debian_version`, can we use `BindPaths=` or use libredirect (see `nixos/modules/services/networking/pppd.nix`) to only make this visible for hp-ams?
