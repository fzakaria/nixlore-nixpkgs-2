From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: resolve mdns over only over ipv4
Date: Wed, 11 Oct 2023 20:58:43 +0000
Message-ID: <258424.rc1355773972@nixpkgs.nixlore.dev>
In-Reply-To: <258424.patch.bba808dbfa89@nixpkgs.nixlore.dev>
References: <258424@nixpkgs.nixlore.dev> <258424.patch.bba808dbfa89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258424#discussion_r1355773972
X-GitHub-Login: flokli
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

This is a breaking change, and prevents hosts announcing themselves over IPv6 only (for example, because they don't ship with IPv4 or a DHCPv4 client.

This should definitely be configurable, if not opt-in.
