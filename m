From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sun, 18 Jun 2023 12:37:00 +0000
Message-ID: <238323.rc1233274022@nixpkgs.nixlore.dev>
In-Reply-To: <238323.rc1233131835@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev> <238323.rc1233131835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#discussion_r1233274022
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -76,12 +76,7 @@ let
> [...]
>        contentPath = content;
> -    }) // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) {
> -      # post-link-hook expects codesign_allocate to be in PATH
> -      # https://github.com/NixOS/nixpkgs/issues/154203
> -      # https://github.com/NixOS/nixpkgs/issues/148189
> -      nativeBuildInputs = [ stdenv.cc.bintools ];
> -    }) ''
> +    })) ''

Nice! The workaround currently applied stopped working at some point anyways: https://hydra.nixos.org/job/nixpkgs/haskell-updates/tests.haskell.writers.aarch64-darwin
