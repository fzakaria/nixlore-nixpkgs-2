From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Mon, 01 Feb 2021 09:43:48 +0000
Message-ID: <109393.rc567684958@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc567615958@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc567615958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567684958
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeBuildInputs = [ coreutils ];
> +
> +  subPackages = [ "cmd/bee" ];
> +
> +  # no symbol table, no debug info, and pass the commit for the version string
> +  buildFlags = lib.optionalString ( lib.hasAttr "goVersionString" versionSpec)
> +    "-ldflags -s -ldflags -w -ldflags -X=github.com/ethersphere/bee.commit=${versionSpec.goVersionString}";

```
Building subPackage ./cmd/bee
flag provided but not defined: -s
usage: go install [-i] [build flags] [packages]
Run 'go help install' for details.
```

the thing is that -ldflags passes stuff to the linker, and probably something somewhere screws up the nested quoting?

i tried a few combinations, but i could make only this one work.
