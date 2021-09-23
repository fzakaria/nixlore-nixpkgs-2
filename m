From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] netbsd.compat: fix libs by using cctools strip as objcopy
Date: Thu, 23 Sep 2021 01:18:20 +0000
Message-ID: <139046.rc714413039@nixpkgs.nixlore.dev>
In-Reply-To: <139046.patch.9eb591df1096@nixpkgs.nixlore.dev>
References: <139046@nixpkgs.nixlore.dev> <139046.patch.9eb591df1096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139046#discussion_r714413039
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -204,9 +202,15 @@ in lib.makeScopeWithSplicing
>        "TSORT=cat"
>        # Can't process man pages yet
>        "MKSHARE=no"
> +    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # GNU objcopy produces broken .a libs which won't link into dependers.
> +      # Makefiles only invoke `$OBJCOPY -x/-X`, so cctools strip works here.
> +      "OBJCOPY=${buildPackages.darwin.cctools}/bin/strip"

Oops: I meant to ask why we're explicitly referencing cctools here: `strip` is already on the PATH, so we shouldn't need to (and we're expecting to use the same toolchain for this as everything else; since we use strip all over the place in nixpkgs if it can't deal with Mach-O binaries you're already in a World of Pain)
