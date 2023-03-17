From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configures Portunus to listen only on the IPv6 loopback address.
Date: Fri, 17 Mar 2023 16:18:43 +0000
Message-ID: <221685.rc1140440455@nixpkgs.nixlore.dev>
In-Reply-To: <221685.rc1140425299@nixpkgs.nixlore.dev>
References: <221685@nixpkgs.nixlore.dev> <221685.rc1140425299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221685#discussion_r1140440455
X-GitHub-Login: acarrico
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

If you look at my table in https://github.com/NixOS/nixpkgs/issues/221678, it isn't dualstack (if I understand correctly). Apparently [::1] is either IPv4, or IPv6. It is true that [::] was both, but we have removed that.
