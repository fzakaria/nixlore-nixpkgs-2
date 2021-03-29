From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Mon, 29 Mar 2021 23:57:58 +0000
Message-ID: <117102.rc603688624@nixpkgs.nixlore.dev>
In-Reply-To: <117102.rc603157706@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev> <117102.rc603157706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#discussion_r603688624
X-GitHub-Login: peterhoeg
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

This file isn't used for anything else, so overwriting it should be safe - albeit poor form, so it's been changed. And yes, it needs to run in the `false` case too to disable. Fixed.
