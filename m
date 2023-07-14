From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Fri, 14 Jul 2023 22:19:47 +0000
Message-ID: <236407.rc1264213870@nixpkgs.nixlore.dev>
In-Reply-To: <236407.rc1262990691@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.rc1262990691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1264213870
X-GitHub-Login: thomasjm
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

It doesn't do anything for this derivation. It turned out to be useful for a downstream project I'm working on to make the `CARGO_HOME` directory available. 

In my case, I wanted to build an environment with `evcxr.withPackages`, and also run `rust-analyzer` against the same environment.
