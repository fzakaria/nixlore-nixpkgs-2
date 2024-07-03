From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spiped: remove broken chmod's from preStart
Date: Wed, 03 Jul 2024 12:26:53 +0000
Message-ID: <209368.rc1664108980@nixpkgs.nixlore.dev>
In-Reply-To: <209368.patch.7734ba138e5f@nixpkgs.nixlore.dev>
References: <209368@nixpkgs.nixlore.dev> <209368.patch.7734ba138e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209368#discussion_r1664108980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spiped.nix b/nixos/modules/services/networking/spiped.nix
> @@ -64,9 +64,10 @@ in
> [...]
>                    daemon runs as the `spiped` user, the
> -                  key file must be somewhere owned by that user. By
> -                  default, we recommend putting the keys for any spipe
> -                  services in `/var/lib/spiped`.
> +                  key file must be somewhere owned by that user. To
> +                  securely manage within your configuration, rather
> +                  than referencing static files, consider a tool such
> +                  as agenix or sops-nix.

```suggestion
                  Name of a file containing the spiped key.
                  As the daemon runs as the `spiped` user,
                  the key file must be readable by that user.
                  To securely manage the file within your configuration
                  consider a tool such as agenix or sops-nix.
```
