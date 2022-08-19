From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Fri, 19 Aug 2022 13:19:35 +0000
Message-ID: <164129.rc950182108@nixpkgs.nixlore.dev>
In-Reply-To: <164129.patch.f9fd55d93a3c@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev> <164129.patch.f9fd55d93a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#discussion_r950182108
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/lxc-container.nix b/nixos/modules/profiles/lxc-container.nix
> @@ -0,0 +1,47 @@
> [...]
> +      }
> +    ];
> +
> +    extraCommands = "mkdir -p proc sys dev";
> +  };
> +
> +  # Add the overrides from lxd distrobuilder
> +  systemd.extraConfig = ''

Please update overrides:
https://github.com/lxc/distrobuilder/blob/f15eec09df7b04f1bede66b0f31354da66748c9a/distrobuilder/main.go#L622
