From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: switch to exfatprogs if applicable kernel
Date: Wed, 30 Jun 2021 13:58:17 +0000
Message-ID: <128624.rc661501275@nixpkgs.nixlore.dev>
In-Reply-To: <128624.patch.a049d842292f@nixpkgs.nixlore.dev>
References: <128624@nixpkgs.nixlore.dev> <128624.patch.a049d842292f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128624#discussion_r661501275
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/exfat.nix b/nixos/modules/tasks/filesystems/exfat.nix
> @@ -4,8 +4,10 @@ with lib;
>  
>  {
>    config = mkIf (any (fs: fs == "exfat") config.boot.supportedFilesystems) {
> -
> -    system.fsPackages = [ pkgs.exfat ];
> -
> +    system.fsPackages = with config.boot.kernelPackages; (if kernelOlder "5.7" then [

I'd just use
```suggestion
    system.fsPackages = if config.boot.kernelPackages.kernelOlder "5.7" then [
```

The `with ;` expression has some problems, see https://nix.dev/anti-patterns/language#with-attrset-expression, and in this case it's not really necessary.
