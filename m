From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Fri, 18 Feb 2022 12:04:50 +0000
Message-ID: <147559.rc809939320@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#discussion_r809939320
X-GitHub-Login: SuperSandro2000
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

```suggestion
    # Put those packages in the global environment
    # so that syncoid can find them when targeting this host through ssh.
    environment.systemPackages = with pkgs; [
      lzop
      mbuffer
    ];
```
