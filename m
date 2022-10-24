From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 04:29:50 +0000
Message-ID: <197478.rc1002874427@nixpkgs.nixlore.dev>
In-Reply-To: <197478.patch.cefb386e7813@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.patch.cefb386e7813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1002874427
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

This is an instance of [IFD](https://nixos.wiki/wiki/Import_From_Derivation), which is a no-go for Nixpkgs. Add the copy to `cargoUpdateHook`, and set `cargoVendorSha256` instead.
