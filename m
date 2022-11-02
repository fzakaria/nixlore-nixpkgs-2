From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 02 Nov 2022 13:44:30 +0000
Message-ID: <189977.rc1011791425@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.a567024b44e9@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.a567024b44e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1011791425
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/sourcekit-lsp/default.nix b/pkgs/development/compilers/swift/sourcekit-lsp/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # TODO: BuildServerBuildSystemTests fails
> +  #doCheck = true;
> +
> +  installPhase = ''
> +    binPath="$(swiftpmBinPath)"
> +    mkdir -p $out/bin
> +    cp $binPath/sourcekit-lsp $out/bin/

```suggestion
    mkdir -p $out/bin
    cp "$(swiftpmBinPath)"/sourcekit-lsp $out/bin/
```

The intermediate variable doesn't really add anything IMO.

Where does `swiftpmBinPath` come from though, a hook? And do we want to use `lib.getBin` with it?
