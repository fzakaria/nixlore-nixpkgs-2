From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: 2016.03 -> 4.4.1
Date: Sat, 27 Mar 2021 10:21:54 +0000
Message-ID: <116415.rc602700845@nixpkgs.nixlore.dev>
In-Reply-To: <116415.rc602645723@nixpkgs.nixlore.dev>
References: <116415@nixpkgs.nixlore.dev> <116415.rc602645723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116415#discussion_r602700845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -1,34 +1,39 @@
> [...]
> +    runHook postBuild
>    '';
>  
>    installPhase = ''
> -    ./b2 install --prefix=$out
> +    runHook preInstall
> +    ./b2 install --prefix="$out"
> +    ln -s b2 "$out/bin/bjam"

Turns out the `fixupPhase` prefers relative symlinks anyway:
```
rewriting symlink /nix/store/z1cx1qsjqyx9dzxsxd67cn1jm3mwhc71-boost-build-4.4.1/bin/bjam to be relative to /nix/store/z1cx1qsjqyx9dzxsxd67cn1jm3mwhc71-boost-build-4.4.1
```
