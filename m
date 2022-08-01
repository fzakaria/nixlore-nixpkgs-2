From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5, libsForQt5: 5.12 -> 5.14 on darwin
Date: Mon, 01 Aug 2022 09:09:05 +0000
Message-ID: <168524.rc934306285@nixpkgs.nixlore.dev>
In-Reply-To: <168524.patch.a88af94894f3@nixpkgs.nixlore.dev>
References: <168524@nixpkgs.nixlore.dev> <168524.patch.a88af94894f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168524#discussion_r934306285
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19842,9 +19842,9 @@ with pkgs;
>      qt5 = qt515;
>    });
>  
> -  # TODO bump to 5.14 on darwin once it's not broken; see #95199
> -  qt5 =        if stdenv.hostPlatform.isDarwin then qt512 else qt515;
> -  libsForQt5 = if stdenv.hostPlatform.isDarwin then libsForQt512 else libsForQt515;
> +  # TODO bump to 5.15 on darwin once it's not broken; see #125548
> +  qt5 =        if stdenv.hostPlatform.isDarwin then qt514 else qt515;

Qt 5.15 is working on both x86_64-darwin and aarch64-darwin now (as of #180327). 

```
Build Status for libsForQt515.qtbase.aarch64-darwin on nixpkgs/staging-next
✔ qtbase-5.15.5 from 2022-07-30 - https://hydra.nixos.org/build/185784694
Build Status for libsForQt515.qtbase.x86_64-darwin on nixpkgs/staging-next
✔ qtbase-5.15.5 from 2022-07-30 - https://hydra.nixos.org/build/185777883
```
