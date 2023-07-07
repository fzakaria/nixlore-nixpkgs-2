From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Fri, 07 Jul 2023 22:41:03 +0000
Message-ID: <240982.rc1256571704@nixpkgs.nixlore.dev>
In-Reply-To: <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1256571704
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,277 @@
> [...]
> +    Group = "jool";
> +    DynamicUser = true;
> +
> +    # Restrict filesystem to only read the jool module
> +    TemporaryFileSystem = [ "/" ];
> +    BindReadOnlyPaths = [
> +      builtins.storeDir
> +      "/run/current-system/kernel-modules"

Shouldn't this be `/run/booted-system` ?

This will fail on system if you don't reboot to have the new kernel for the current-system, which is a bit of a shame IMHO.
