From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] netbsd.compat: fix libs by using cctools strip as objcopy
Date: Thu, 23 Sep 2021 01:22:21 +0000
Message-ID: <139046.rc714414126@nixpkgs.nixlore.dev>
In-Reply-To: <139046.rc714413039@nixpkgs.nixlore.dev>
References: <139046@nixpkgs.nixlore.dev> <139046.rc714413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139046#discussion_r714414126
X-GitHub-Login: r-burns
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

Yeah that's fair. Just wanted to make it abundantly clear that you have to use the special cctools strip on macOS. I guess that's already implied by $STRIP when hostPlatform.isDarwin.
