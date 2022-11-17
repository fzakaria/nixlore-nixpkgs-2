From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dbus: Clean up
Date: Thu, 17 Nov 2022 18:44:26 +0000
Message-ID: <201647.rc1025570616@nixpkgs.nixlore.dev>
In-Reply-To: <201647.patch.5acdf854673f@nixpkgs.nixlore.dev>
References: <201647@nixpkgs.nixlore.dev> <201647.patch.5acdf854673f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201647#discussion_r1025570616
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -102,10 +82,12 @@ in
>  
>      users.groups.messagebus.gid = config.ids.gids.messagebus;
>  
> -    systemd.packages = [ pkgs.dbus.daemon ];
> +    systemd.packages = [
> +      pkgs.dbus
> +    ];

Why do we need the regular package rather than daemon here?
