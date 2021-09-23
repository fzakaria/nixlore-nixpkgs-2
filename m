From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] netbsd.compat: fix libs by using cctools strip as objcopy
Date: Thu, 23 Sep 2021 01:54:37 +0000
Message-ID: <139046.rc714422883@nixpkgs.nixlore.dev>
In-Reply-To: <139046.patch.9eb591df1096@nixpkgs.nixlore.dev>
References: <139046@nixpkgs.nixlore.dev> <139046.patch.9eb591df1096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139046#discussion_r714422883
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -204,9 +202,15 @@ in lib.makeScopeWithSplicing
> [...]
> +    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # GNU objcopy produces broken .a libs which won't link into dependers.
> +      # Makefiles only invoke `$OBJCOPY -x/-X`, so cctools strip works here.
> +      "OBJCOPY=${buildPackages.darwin.cctools}/bin/strip"
>      ];
>      RENAME = "-D";
>  
> +    passthru.tests = { netbsd-install = self.install; };

I would have perhaps added a comment as to why this test is added. Might be hard to figure out what this is testing exactly in the future.
