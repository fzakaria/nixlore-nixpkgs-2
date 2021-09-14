From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Tue, 14 Sep 2021 04:02:32 +0000
Message-ID: <128749.rc707891200@nixpkgs.nixlore.dev>
In-Reply-To: <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r707891200
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    echo "Running npm ci $NPM_FLAGS"
> +    npm ci $NPM_FLAGS
> +  '';
> +
> +  installPhase = ''
> +    if [[ -n $makeTarball ]]; then
> +        # Produce a deterministic tarball
> +        tar -czf $out --owner=0 --group=0 --numeric-owner --format=gnu \

one thing that is curious to me is that cargo by default makes a tarball, there is no way to not make a tarball.
([ref](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetchCargoTarball.nix))
I wonder if anybody what motivated that decision.

Checking the go code, it does not make a tarball at all. ([ref](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L64))

I wonder why
- go took an opposite approach from rust
- why it would be good to have both ?

I'm guessing the tarball can help if you need to remote-build ?
