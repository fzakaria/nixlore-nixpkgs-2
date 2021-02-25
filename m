From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Thu, 25 Feb 2021 21:21:57 +0000
Message-ID: <114000.rc583209337@nixpkgs.nixlore.dev>
In-Reply-To: <114000.rc583139917@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.rc583139917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r583209337
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -127,21 +156,29 @@ in
> [...]
> -      # copy themes into working directory for patching
> +      # Copy themes into working directory for patching
>        mkdir themes
> -      # use -L to copy the directories proper, not the symlinks to them
> -      cp -r -L ${themesEnv}/share/plymouth/themes/{text,details,${cfg.theme}} themes
>  
> -      # patch out any attempted references to the theme or plymouth's themes directory
> +      # Use -L to copy the directories proper, not the symlinks to them.

extraUtils can't contain references to nix/store, and that's why we're patching. I thought that bit is usually a bit obvious whenever you're working with extraUtilsCommands
