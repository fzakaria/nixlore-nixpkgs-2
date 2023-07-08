From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sat, 08 Jul 2023 07:46:13 +0000
Message-ID: <240982.rc1257135842@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1256571704@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1256571704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1257135842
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

I'll have to test this, I'm not sure what happens after switching the kernel.
