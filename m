From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 13:08:25 +0000
Message-ID: <197478.rc1003292900@nixpkgs.nixlore.dev>
In-Reply-To: <197478.rc1002874427@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.rc1002874427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1003292900
X-GitHub-Login: winterqt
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

> Hmm, that does fix it. It's weird to me that `postPatch = "cp ${cargoLock} Cargo.lock";` isn't enough to pass the check on its own though, and it looks like that's required even after this change too.

This is because the Cargo tarball derivation doesn't inherit the `postPatch` attribute, at least when using `buildRustPackage`.

> After this change, `nix-env -iA cargo-llvm-cov -f .` is spending a lot of time updating the crates.io index and downloading and vendoring crates, which the IFD version wasn't doing. I don't know if that means this change broke memoization completely or if it just busted an existing cache, but I thought it'd be worth mentioning.

This is expected -- the memoization of the crate files requires IFD. The `cargoLock.lockFile` mechanism and the vendoring mechanism are separate ways of retrieving the dependencies, one using IFD (and allowing for memoization) and one not.
