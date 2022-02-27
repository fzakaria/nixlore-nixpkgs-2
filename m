From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sun, 27 Feb 2022 00:11:57 +0000
Message-ID: <159187.rc815369335@nixpkgs.nixlore.dev>
In-Reply-To: <159187.patch.9917af7fe0e3@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.patch.9917af7fe0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r815369335
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1212,6 +1212,23 @@ in
> [...]
> +      "/var/log/wtmp" = mapAttrs (_: mkDefault) {
> +        frequency = "monthly";
> +        keep = 1;
> +        extraConfig = ''
> +          create 0664 root ${config.users.groups.utmp.name}
> +        '';
> +      };
> +    };

imo these should only be enabled if logrotate is enabled otherwise this just pulls in unnecessary dependencies

i don't have mailutils or guile on my system and i have lots of packages and modules enabled
