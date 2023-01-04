From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.compiler.ghcHEAD: support JS backend
Date: Wed, 04 Jan 2023 09:10:14 +0000
Message-ID: <208947.rc1061269333@nixpkgs.nixlore.dev>
In-Reply-To: <208947.patch.1ee0f4c2aa2f@nixpkgs.nixlore.dev>
References: <208947@nixpkgs.nixlore.dev> <208947.patch.1ee0f4c2aa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208947#discussion_r1061269333
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -70,9 +70,16 @@
> [...]
> +  # Note: llvmPackages is explicitly taken from buildPackages instead of relying
> +  # on splicing. Splicing will evaluate the adjacent (pkgsHostTarget) llvmPackages
> +  # which is sometimes problematic: llvmPackages.clang looks at targetPackages.stdenv.cc
> +  # which, in the unfortunate case of pkgsCross.ghcjs, `throw`s. If we explicitly
> +  # take buildPackages.llvmPackages, this is no problem because
> +  # `buildPackages.targetPackages.stdenv.cc == stdenv.cc` relative to us. Working
> +  # around this is important, because systemd is in the dependency closure of
> +  # GHC via emscripten and jdk.

After dropping this commit and rebasing upon #208993 I get the same derivation from `pkgsCross.ghcjs.buildPackages.haskell.compiler.ghcHEAD`.  Would you consider doing that?

Then the systemd expression maintainers don't need to carry this comment reminding them to not do certain things in order to avoid breaking ghcjs... it moves the ghcjs-specific workaround into the preexisting `if targetPlatform.isGhcjs` block in `pkgs/stdenv/cross/default.nix`.
