From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursor-theme: init at 2020-02-24
Date: Thu, 06 Jul 2023 10:47:31 +0000
Message-ID: <241054.rc1254265665@nixpkgs.nixlore.dev>
In-Reply-To: <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
References: <241054@nixpkgs.nixlore.dev> <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241054#discussion_r1254265665
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursor-theme/default.nix b/pkgs/data/icons/vimix-cursor-theme/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons/Vimix{,-white}-cursors
> +    cp -r dist/{cursors,index.theme} $out/share/icons/Vimix-cursors
> +    cp -r dist-white/{cursors,index.theme} $out/share/icons/Vimix-white-cursors
> +    runHook postInstall

```suggestion
    runHook preInstall

    mkdir -p $out/share/icons/Vimix{,-white}-cursors
    cp -r dist/{cursors,index.theme} $out/share/icons/Vimix-cursors
    cp -r dist-white/{cursors,index.theme} $out/share/icons/Vimix-white-cursors

    runHook postInstall
```
just a small  formating nitpick
