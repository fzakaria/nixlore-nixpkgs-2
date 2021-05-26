From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Wed, 26 May 2021 07:49:31 +0000
Message-ID: <123841.rc639482696@nixpkgs.nixlore.dev>
In-Reply-To: <123841.rc639303341@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev> <123841.rc639303341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r639482696
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -121,6 +121,9 @@ in
>  
>        systemd.packages = [ cfg.package ];
>  
> +      systemd.services.podman.path = [
> +        pkgs.iproute2

Non-root podman doesn't manipulate network objects though, so I figured this place is appropriate. It's efficient from a technical standpoint. Let me know if you still want to move it.
