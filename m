From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 09 Jul 2023 11:47:29 +0000
Message-ID: <240982.rc1257467495@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1256571704@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1256571704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1257467495
X-GitHub-Login: rnhmjoj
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

I can't easiliy test switching to an incompatible kernel/kernel module, however /run/booted-system seems to work too, and it makes more sense.
