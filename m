From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 19 Feb 2022 20:04:15 +0000
Message-ID: <147559.rc810532105@nixpkgs.nixlore.dev>
In-Reply-To: <147559.rc809939320@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev> <147559.rc809939320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#discussion_r810532105
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -195,6 +195,13 @@ in
> [...]
>      };
> +
> +  # Put those packages in the global environment
> +  # so that syncoid can find them when targeting this host through ssh.
> +  environment.systemPackages = [
> +    pkgs.lzop
> +    pkgs.mbuffer
> +  ];

Thanks!
