From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.59.2 -> 0.61.0
Date: Sat, 05 Nov 2022 03:38:58 +0000
Message-ID: <196496.rc1014556978@nixpkgs.nixlore.dev>
In-Reply-To: <196496.rc1013845756@nixpkgs.nixlore.dev>
References: <196496@nixpkgs.nixlore.dev> <196496.rc1013845756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196496#discussion_r1014556978
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/unwrapped.nix b/pkgs/development/tools/rust/bindgen/unwrapped.nix
> @@ -7,18 +7,15 @@ let
> [...]
> -    owner = "rust-lang";
> -    repo = "rust-bindgen";
> -    rev = "v${version}";
> -    sha256 = "sha256-bJYdyf5uZgWe7fQ80/3QsRV0qyExYn6P9UET3tzwPFs=";
> +  src = fetchCrate {
> +    pname = "bindgen-cli";
> +    inherit version;
> +    sha256 = "sha256-sKcKIAkUC2GfAZ4tJBNweXhoFzqO95iCpHgekpOyHzc=";

Sadly fetching from GitHub results in `error: the lock file /build/source/Cargo.lock needs to be updated but --frozen was passed to prevent this`.  I used `fetchCrate` to avoid patching the `Cargo.lock`.

There are no prior releases for `bindgen-cli` on crates.io because the CLI was separated from the library in this release.  Future releases will be under the `bindgen-cli` crate.

Do you still want me to add a comment, and if so explaining what exactly? Sorry to be a little dense, but I want to make sure I understand what it is that should be documented :)
