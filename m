From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 16:24:12 +0000
Message-ID: <197478.rc1003515541@nixpkgs.nixlore.dev>
In-Reply-To: <197478.rc1002874427@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.rc1002874427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1003515541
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

> I honestly don't see what you mean -- as long as the patches result in the same lockfile being vendored as being added in the source, it shouldn't matter. Not sure why it was done like it is (e.g. separate `cargoPatches` array), sadly.

Uhhh well I thought that dependencies were vendored as a separate derivation from the one where the build happens, so then I also thought that because there are two derivations, you have to copy the lockfile in twice, once for each derivation. But I could be completely wrong, I don't know the internals of `buildRustPackage` that well.

> if i understood correctly, we can also use postFetch here inside the fetchFromGitHub

Oh you mean to copy the lockfile in? That would definitely be easier, I'll try it
