From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Thu, 06 Jul 2023 11:34:30 +0000
Message-ID: <236389.rc1254311124@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1252295911@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1252295911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1254311124
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -240,5 +241,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>        };
>  
>      in
> -      nixos.config.system.build.macos-builder-installer;
> +      nixos.config.system.build.macos-builder-installer) { modules = [ ]; };
> +
> +} // lib.optionalAttrs config.allowAliases {
> +  builder = throw "'darwin.builder' has been renamed to 'darwin.linux-builder' and requires a migration: https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder"; # added 2023-07-04

Updated :+1:
