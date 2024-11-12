From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Tue, 12 Nov 2024 06:18:04 +0000
Message-ID: <208181.rc1837537106@nixpkgs.nixlore.dev>
In-Reply-To: <208181.rc1835960706@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.rc1835960706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1837537106
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -1,88 +1,135 @@
> [...]
> +        '';
> +      }
> +    );
>  
> -  # Makes nix-update-script pick up the fetchurl for the webapp.
> -  # https://github.com/Mic92/nix-update/blob/1.3.1/nix_update/eval.py#L179
> -  offlineCache = webapp;
> +    webapp = fetchurl {

Sadly does not appear to be possible since the lockfile is inconsistent with hashes.
