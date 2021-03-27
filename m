From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: 2016.03 -> 4.4.1
Date: Sat, 27 Mar 2021 00:54:09 +0000
Message-ID: <116415.rc602645723@nixpkgs.nixlore.dev>
In-Reply-To: <116415.patch.3114c599c5b2@nixpkgs.nixlore.dev>
References: <116415@nixpkgs.nixlore.dev> <116415.patch.3114c599c5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116415#discussion_r602645723
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ln -s $out/bin/b2 $out/bin/bjam
```
