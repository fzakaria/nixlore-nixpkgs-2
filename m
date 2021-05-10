From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Mon, 10 May 2021 05:56:10 +0000
Message-ID: <122158.rc629066352@nixpkgs.nixlore.dev>
In-Reply-To: <122158.rc628958022@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.rc628958022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r629066352
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -0,0 +1,142 @@
> [...]
> +        tar xf "${crateTarball}" -C $out --strip-components=1
> +
> +        # Cargo is happy with largely empty metadata.
> +        printf '{"files":{},"package":"${pkg.checksum}"}' > "$out/.cargo-checksum.json"
> +      ''
> +      else if gitParts != null then
> +      let
> +        sha256 = gitShaOutputHash.${gitParts.sha} or lib.fakeHash;

Maybe it should throw and give useful instructions. The traces are really easy to miss. I’ll change this later today.
