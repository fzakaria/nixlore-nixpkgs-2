From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 17:44:24 +0000
Message-ID: <197478.rc1003589557@nixpkgs.nixlore.dev>
In-Reply-To: <197478.rc1002874427@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.rc1002874427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1003589557
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo;
> +    rev = "v${version}";
> +    sha256 = "sha256-2O0MyL4SF/2AUpgWYUDWQ5dDpa84pwmnKGtAaWi5bwQ=";
> +  };
> +
> +  cargoLock.lockFile = "${cargoLock}";

So I've just swapped over to @figsoda's `postFetch` suggestion, and this also obviates the need for the changes to `fetchCargoTarball`. I've left that commit in though because we probably want to do it anyway. Let me know if we want to drop it since it's not required anymore though.

> However, I think we also shouldn't have this issue in the first place; ideally, the dependencies derivation would inherit the `postPatch` phase from the parent drv when using `buildRustPackage` -- or supply a separate option for it, like `cargoPatches`. But we have `cargoUpdateHook` so honestly I don't know. Maybe we should refactor how this works a bit? _shrug_

I am in agreement with all of this, lol
