From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Tue, 04 May 2021 22:03:14 +0000
Message-ID: <121706.rc626140261@nixpkgs.nixlore.dev>
In-Reply-To: <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev> <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#discussion_r626140261
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    # patchShebangs doesn't work for this Makefile, do it manually
> +    substituteInPlace Makefile --replace '/bin/bash' '${stdenv.shell}'
> +
> +    GO111MODULE=on
> +    make install
> +
> +    runHook postBuild
> +  '';

Hmm, can you check if adding the following instead of overriding `buildPhase` produces the same result?
```
  subPackages = [ "." ];

  buildFlags = [ "-tags sqlite" ];

  preBuild = ''
    # Patch shebangs
    ...
    # patchShebangs doesn't work for this Makefile, do it manually
    ...
  '';
```
