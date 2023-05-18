From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: unstable-2023-01-31 -> unstable-2023-05-13
Date: Thu, 18 May 2023 12:27:36 +0000
Message-ID: <231609.rc1197755427@nixpkgs.nixlore.dev>
In-Reply-To: <231609.patch.c252f8280090@nixpkgs.nixlore.dev>
References: <231609@nixpkgs.nixlore.dev> <231609.patch.c252f8280090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231609#discussion_r1197755427
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -2,77 +2,94 @@
> [...]
>  
> +  cargoRoot = "rust-src";
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "bindgen-0.64.0" = "sha256-GNG8as33HLRYJGYe0nw6qBzq86aHiGonyynEM7gaEE4=";
> +    };
> +  };

Mind explaining to me what is the advantage of embedding the `Cargo.lock` here? Instead of using from `"${src}/${cargoRoot}/Cargo.lock";`.

The only things I see are cons:
- Evaluation time goes up;
- Nixpkgs objects when cloning are bigger;
- Reviewing has a bigger diff to cover;
- Manually bumping the version now means you also have to bump the `./Cargo.lock`;
- When overriding, you'll need to override `cargoDeps` besides `src` and `version`;
- Using it from `src` already guarantees reproducibility since we have the source hashed.
