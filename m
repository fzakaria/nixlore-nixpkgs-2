From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Sun, 05 Dec 2021 05:38:42 +0000
Message-ID: <135841.rc762513578@nixpkgs.nixlore.dev>
In-Reply-To: <135841.patch.67b6d9ba7a25@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev> <135841.patch.67b6d9ba7a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#discussion_r762513578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-control-center/default.nix b/pkgs/os-specific/linux/tuxedo-control-center/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    export npm_config_nodedir=${nodejs}
> +    npm run build-native   # Builds to ./build/Release/TuxedoIOAPI.node
> +
> +    npm run build-ng-prod
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out

```suggestion
    runHook preInstall

    mkdir -p $out
```
