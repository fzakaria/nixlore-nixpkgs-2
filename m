From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma-engines: add support for darwin
Date: Thu, 07 Oct 2021 20:34:45 +0000
Message-ID: <140855.rc724513359@nixpkgs.nixlore.dev>
In-Reply-To: <140855.patch.d08986bdaf44@nixpkgs.nixlore.dev>
References: <140855@nixpkgs.nixlore.dev> <140855.patch.d08986bdaf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140855#discussion_r724513359
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -52,7 +57,7 @@ in rustPlatform.buildRustPackage rec {
>      description = "A collection of engines that power the core stack for Prisma";
>      homepage = "https://www.prisma.io/";
>      license = licenses.asl20;
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

This can be simplified into:

```suggestion
    platforms = platforms.unix;
```
