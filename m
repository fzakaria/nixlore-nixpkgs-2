From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Thu, 28 Sep 2023 14:17:56 +0000
Message-ID: <233991.rc1340228451@nixpkgs.nixlore.dev>
In-Reply-To: <233991.patch.1f572c65632f@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev> <233991.patch.1f572c65632f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#discussion_r1340228451
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/librenms/default.nix b/pkgs/servers/monitoring/librenms/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +let
> +  package = (import ./composition.nix {
> +    inherit pkgs;
> +    inherit (stdenv.hostPlatform) system;
> +    noDev = true; # Disable development dependencies
> +    php = php82;
> +  });
> +

Have you considered trying the new PHP builder which is FOD-style to reduce the footprint of that PR?
