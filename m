From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.59.2 -> 0.61.0
Date: Fri, 04 Nov 2022 10:23:29 +0000
Message-ID: <196496.rc1013845756@nixpkgs.nixlore.dev>
In-Reply-To: <196496.patch.ea0843e03cf3@nixpkgs.nixlore.dev>
References: <196496@nixpkgs.nixlore.dev> <196496.patch.ea0843e03cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196496#discussion_r1013845756
X-GitHub-Login: alyssais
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

Old releases of bindgen-cli seem to be removed from crates.io, so I don't think we should make this change.  It would mean that the package can't be built any more when a new upstream version comes out.

Edit: we should maybe add a comment explaining this so nobody tries to change it in future.
