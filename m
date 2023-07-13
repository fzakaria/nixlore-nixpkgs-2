From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Thu, 13 Jul 2023 19:47:16 +0000
Message-ID: <236407.rc1262990691@nixpkgs.nixlore.dev>
In-Reply-To: <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1262990691
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -54,6 +53,10 @@ evcxr.overrideAttrs (oldAttrs: {
>            "--set" "CARGO_HOME" "${cargoHome packageNames}"
>            "--prefix" "PATH" ":" "${lib.makeBinPath [rustc cargo]}"
>          ];
> +
> +        passthru = {
> +          cargoHome = cargoHome packageNames;
> +        };

This calls `cargoHome packageNames` twice (here and in the `makeWrapperArgs`). I'm not familiar with this: what does this passthru do?
