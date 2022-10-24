From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 05:28:25 +0000
Message-ID: <197478.rc1002892826@nixpkgs.nixlore.dev>
In-Reply-To: <197478.rc1002874427@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.rc1002874427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1002892826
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

Right, because the Cargo update hook runs after that check, but before anything else, for whatever reason.

I personally don't see any downsides to moving it above that check -- do you mind making a commit to do that on this branch, before the addition of the package? (You can pick if it goes before or after the maintainer addition, though -- whatever seems "more correct" in that regard.)

Name it something like `fetchCargoTarball: run cargoUpdateHook before checking for Cargo.lock` or similar, not sure.

I'll ping someone re: that change after you push it just in case it's undesirable for whatever reason.
