From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitterentropy-rngd: init at 1.2.8
Date: Thu, 19 Oct 2023 15:26:10 +0000
Message-ID: <260275.rc1365734294@nixpkgs.nixlore.dev>
In-Reply-To: <260275.patch.e98a8367ecfa@nixpkgs.nixlore.dev>
References: <260275@nixpkgs.nixlore.dev> <260275.patch.e98a8367ecfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260275#discussion_r1365734294
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jitterentropy-rngd/package.nix b/pkgs/by-name/ji/jitterentropy-rngd/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    make install DESTDIR= PREFIX=$out UNITDIR=$out/lib/systemd/system
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out
    make install DESTDIR= PREFIX=$out UNITDIR=$out/lib/systemd/system
    
    runHook postInstall
  '';
```
