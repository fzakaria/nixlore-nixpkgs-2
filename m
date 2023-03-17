From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configures Portunus to listen only on the IPv6 loopback address.
Date: Fri, 17 Mar 2023 16:05:02 +0000
Message-ID: <221685.rc1140425299@nixpkgs.nixlore.dev>
In-Reply-To: <221685.patch.ff1aa31baedf@nixpkgs.nixlore.dev>
References: <221685@nixpkgs.nixlore.dev> <221685.patch.ff1aa31baedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221685#discussion_r1140425299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -22,7 +22,7 @@ in
>        description = lib.mdDoc ''
>          Port where the Portunus webserver should listen on.
>  
> -        This must be put behind a TLS-capable reverse proxy because Portunus only listens on localhost.
> +        This must be put behind a TLS-capable reverse proxy because Portunus is only configured to listen on ::1, the IPv6 loopback address.

Portunus actually listens on dualstack but I don't think we need that change and I already opened the other as #221684
