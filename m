From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxManualConfig: install GDB scripts
Date: Mon, 20 Mar 2023 16:37:40 +0000
Message-ID: <221707.rc1142407227@nixpkgs.nixlore.dev>
In-Reply-To: <221707.rc1142387889@nixpkgs.nixlore.dev>
References: <221707@nixpkgs.nixlore.dev> <221707.rc1142387889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221707#discussion_r1142407227
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -185,12 +198,14 @@ let
>        '';
>  
>        buildFlags = [
> +        "DTC_FLAGS=-@"

And I moved it out of the `buildDTBs` conditional because I think it's fairly safe to assume that a variable called `DTC_FLAGS` is only going to be used by the devicetree compiler, and if we're not building device tree binaries, the device tree compiler won't be run anyway.
