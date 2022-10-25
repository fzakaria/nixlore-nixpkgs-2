From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloud-init: fix hostname and resolvconf configuration
Date: Tue, 25 Oct 2022 17:39:33 +0000
Message-ID: <193715.rc1004778598@nixpkgs.nixlore.dev>
In-Reply-To: <193715.rc1004643333@nixpkgs.nixlore.dev>
References: <193715@nixpkgs.nixlore.dev> <193715.rc1004643333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193715#discussion_r1004778598
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
> @@ -49,19 +49,17 @@ let
>                gateway: '12.34.56.9'
>            - type: nameserver
>              address:
> -            - '8.8.8.8'
> +            - '6.7.8.9'

Because systemd-resolved automatically adds cloudflare DNS (1.1.1.1) and google DNS (8.8.8.8) as fallback. I wanted to be sure that it is picking up the nameserver from cloud-init instead of using the fallback values.

`assert "8.8.8.8" in unnamed.succeed("resolvectl status")` will pass even if cloud-init failed to set the DNS.
