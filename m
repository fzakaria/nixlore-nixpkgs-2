From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Fri, 20 Jan 2023 14:38:44 +0000
Message-ID: <204005.rc1082627302@nixpkgs.nixlore.dev>
In-Reply-To: <204005.rc1082489035@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev> <204005.rc1082489035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#discussion_r1082627302
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -1,45 +1,120 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    mv opt/ usr/share/ $out
> +
> +    # `unityhub` is a shell wrapper that runs `unityhub-bin`
> +    # Which we don't need and replace with our own custom wrapper

`makeWrapper` should overwrite the existing wrapper, but it still might be worth removing it outright first for clarity.
```suggestion
    # `unityhub` is a shell wrapper that runs `unityhub-bin`
    # Which we don't need and replace with our own custom wrapper
    rm $out/opt/unityhub/unityhub
```
