From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbdoom-3-bfg: init at 1.4.0
Date: Sun, 12 Mar 2023 20:58:09 +0000
Message-ID: <215937.rc1133321466@nixpkgs.nixlore.dev>
In-Reply-To: <215937.patch.c9bef7694e84@nixpkgs.nixlore.dev>
References: <215937@nixpkgs.nixlore.dev> <215937.patch.c9bef7694e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215937#discussion_r1133321466
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cmake -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DFFMPEG=OFF -DBINKDEC=ON ../neo
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install RBDoom3BFG $out/bin/RBDoom3BFG

```suggestion
    runHook preInstall
    mkdir -p $out/bin
    install RBDoom3BFG $out/bin/RBDoom3BFG
    runHook postInstall
```

Don't forget to run hooks when overriding a whole phase
