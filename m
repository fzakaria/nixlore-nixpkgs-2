From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: switch to exfatprogs if applicable kernel
Date: Wed, 30 Jun 2021 01:52:24 +0000
Message-ID: <128624.rc661073523@nixpkgs.nixlore.dev>
In-Reply-To: <128624.patch.a049d842292f@nixpkgs.nixlore.dev>
References: <128624@nixpkgs.nixlore.dev> <128624.patch.a049d842292f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128624#discussion_r661073523
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/exfat.nix b/nixos/modules/tasks/filesystems/exfat.nix
> @@ -1,11 +1,13 @@
> [...]
>  with lib;
>  
>  {
>    config = mkIf (any (fs: fs == "exfat") config.boot.supportedFilesystems) {
> -
> -    system.fsPackages = [ pkgs.exfat ];
> -
> +    system.fsPackages = (if lib.versionOlder "5.7" then [

`lib.versionOlder` needs two arguments.
