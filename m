From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dbus: Clean up
Date: Mon, 21 Nov 2022 09:04:20 +0000
Message-ID: <201647.rc1027740141@nixpkgs.nixlore.dev>
In-Reply-To: <201647.rc1027444690@nixpkgs.nixlore.dev>
References: <201647@nixpkgs.nixlore.dev> <201647.rc1027444690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201647#discussion_r1027740141
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -16,11 +14,11 @@ let
>      serviceDirectories = cfg.packages;
>    };
>  
> +  inherit (lib) mkOption types;

I think it's better than a global `with` or dotting `lib.` everywhere. It's a bit odd but I think it's the best option out of the bunch.
