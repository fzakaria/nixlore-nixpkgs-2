From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sat, 08 May 2021 09:36:55 +0000
Message-ID: <122158.rc628728196@nixpkgs.nixlore.dev>
In-Reply-To: <122158.rc628712660@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.rc628712660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r628728196
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -55,19 +57,21 @@
>  , buildAndTestSubdir ? null
>  , ... } @ args:
>  
> -assert cargoVendorDir == null -> !(cargoSha256 == "" && cargoHash == "");
> +assert cargoVendorDir == null && cargoLock == null -> !(cargoSha256 == "" && cargoHash == "");

Fixed.
