From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: resolve mdns over only over ipv4
Date: Fri, 13 Oct 2023 09:39:22 +0000
Message-ID: <258424.rc1358034098@nixpkgs.nixlore.dev>
In-Reply-To: <258424.rc1355773972@nixpkgs.nixlore.dev>
References: <258424@nixpkgs.nixlore.dev> <258424.rc1355773972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258424#discussion_r1358034098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -265,7 +265,7 @@ in
>  
>      system.nssModules = optional cfg.nssmdns pkgs.nssmdns;
>      system.nssDatabases.hosts = optionals cfg.nssmdns (mkMerge [
> -      (mkBefore [ "mdns_minimal [NOTFOUND=return]" ]) # before resolve
> +      (mkBefore [ "mdns4_minimal [NOTFOUND=return]" ]) # before resolve

Linux by default tries to resolve domains via IPv6 first which causes a big problem here because all the avahi services I use (pulseaudio/pipewire zeroconf, WLED) only announces themself on IPv4. So the first resolution of something in the network takes ~30 seconds mostly because the timeout of IPv6 which makes avahi painfully slow to use and sometimes even unusable. After this change discovering things like WLED devices is near instant especially on software that run avahi in their library code like LedFX. Before this change discovering our WLED devices always took multiple tries and 5 to 10 minutes, now they are found within a few seconds.

Pipewire for example by default only publishes on IPv4 or IPv6 because otherwise the service would be duplicated (https://gitlab.freedesktop.org/prahal/pipewire/-/commit/ab5fe8957be052087178d5b96c1f31323f9360fb) 

> if not opt-in.

This wouldn't be following upstreams recommendation which in my experience is correct.

> This should definitely be configurable

~~How about we make this depended on the IPv6 setting already there and disable that by default?~~ Went with adding new settings instead.
