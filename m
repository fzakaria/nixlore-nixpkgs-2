From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.5.0 -> 1.6.9
Date: Sun, 28 Mar 2021 10:49:20 +0000
Message-ID: <117814.rc602863231@nixpkgs.nixlore.dev>
In-Reply-To: <117814.rc602797309@nixpkgs.nixlore.dev>
References: <117814@nixpkgs.nixlore.dev> <117814.rc602797309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117814#discussion_r602863231
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -2,34 +2,43 @@
> [...]
>    buildPhase = ''
> +    runHook preBuild
> +
> +    patchShebangs ./utils/
>      make BUILD_TIME= build-nogui
> +
> +    runHook postBuild
>    '';

It seems to me that `makeFlags` is ignored by `buildGoModule`.
