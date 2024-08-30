From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 15:42:27 +0000
Message-ID: <233707.rc1738972728@nixpkgs.nixlore.dev>
In-Reply-To: <233707.patch.b7c5fd93f161@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev> <233707.patch.b7c5fd93f161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#discussion_r1738972728
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -89,7 +89,7 @@ let
>  
>    };
>  
> -  fileSystemOpts = { config, ... }: {
> +  fileSystemOpts = let _config = config; in { config, ... }: {

These "save off a name as a local" variables usually are named `config'` but I am fine with this. 

The other way you can do it is to name as `@args` the inputs to this module, then reference `args.config` for the top-level injected config. I rather like that way.
