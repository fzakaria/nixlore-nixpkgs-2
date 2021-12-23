From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Thu, 23 Dec 2021 00:38:10 +0000
Message-ID: <150408.rc774248966@nixpkgs.nixlore.dev>
In-Reply-To: <150408.rc771914594@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.rc771914594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r774248966
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -148,15 +232,61 @@ in {
> [...]
>        {
>          assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
> -
>          message = "This kernel does not support the EFI boot stub";
>        }
> +      {
> +        assertion = builtins.all (filename: !(hasInfix "/" filename)) (builtins.attrNames cfg.extraEntries);
> +        message = "systemd-boot does not support entries within folders";

Fixed :+1:
