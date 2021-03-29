From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Mon, 29 Mar 2021 18:34:43 +0000
Message-ID: <117102.rc603522334@nixpkgs.nixlore.dev>
In-Reply-To: <117102.rc603157706@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev> <117102.rc603157706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#discussion_r603522334
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -365,6 +373,26 @@ in
> [...]
> +          wantedBy = [ "basic.target" ];
> +          serviceConfig.Type = "oneshot";
> +          script = ''
> +            ${set_XDG_CONFIG_HOME}
> +
> +            echo -e "[General]\nsystemdBoot=true" > $XDG_CONFIG_HOME/startkderc
> +          '';
> +        };

It seems you can just call `${pkgs.plasma5Packages.kconfig}/bin/kwriteconfig5` directly in the script.
