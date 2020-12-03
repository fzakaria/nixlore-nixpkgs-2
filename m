From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add `cargoHash` for SRI hashes of vendored deps
Date: Thu, 03 Dec 2020 08:17:43 +0000
Message-ID: <103118.rc534891319@nixpkgs.nixlore.dev>
In-Reply-To: <103118.patch.67a10c88bbf0@nixpkgs.nixlore.dev>
References: <103118@nixpkgs.nixlore.dev> <103118.patch.67a10c88bbf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103118#discussion_r534891319
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -46,22 +52,23 @@
> [...]
>          sha256 = cargoSha256;
>        } // depsExtraArgs)
>      else null;
>  
>    # If we have a cargoSha256 fixed-output derivation, validate it at build time
>    # against the src fixed-output derivation to check consistency.
> -  validateCargoDeps = cargoSha256 != "unset";
> +  validateCargoDeps = !(cargoHash == "" && cargoSha256 == "");

Is there any problem with keeping the value unset here for both?
