From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Sun, 05 Dec 2021 11:03:00 +0000
Message-ID: <135841.rc762545259@nixpkgs.nixlore.dev>
In-Reply-To: <135841.rc762513578@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev> <135841.rc762513578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#discussion_r762545259
X-GitHub-Login: blitz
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

I've added pre/post hooks to build and install.
