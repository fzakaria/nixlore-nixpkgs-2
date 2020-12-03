From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add `cargoHash` for SRI hashes of vendored deps
Date: Thu, 03 Dec 2020 07:46:16 +0000
Message-ID: <103118.rc534835419@nixpkgs.nixlore.dev>
In-Reply-To: <103118.rc519446126@nixpkgs.nixlore.dev>
References: <103118@nixpkgs.nixlore.dev> <103118.rc519446126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103118#discussion_r534835419
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -11,7 +11,13 @@
> [...]
>  { name ? "${args.pname}-${args.version}"
> -, cargoSha256 ? "unset"
> +
> +  # SRI hash
> +, cargoHash ? ""
> +
> +  # Legacy hash
> +, cargoSha256 ? ""

@bhipple any objections against merging this? The `hash` attribute of `fetchurl` is not documented yet either, but this change makes things consistent with `fetchurl`. (It's kinda weird to place SRI hashes in `cargoSha256` as well ;) .)
