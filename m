From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify: refactor, use nix-update
Date: Thu, 07 Sep 2023 04:49:52 +0000
Message-ID: <253605.rc1318078981@nixpkgs.nixlore.dev>
In-Reply-To: <253605.patch.5761b7411e52@nixpkgs.nixlore.dev>
References: <253605@nixpkgs.nixlore.dev> <253605.patch.5761b7411e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253605#discussion_r1318078981
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
> @@ -1,67 +1,47 @@
> [...]
> -    yarn build
> +    mv build $out
>  
> -    cd deps/gotify-ui
> -    rm -rf node_modules
> -    ln -sf $node_modules node_modules
> -    cd ../..
> +    runHook postConfigure

```suggestion
    runHook postInstall
```
