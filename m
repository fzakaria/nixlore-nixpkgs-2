From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sat, 08 May 2021 06:59:54 +0000
Message-ID: <122158.rc628712660@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.b3969f3ad793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r628712660
X-GitHub-Login: andir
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

Perhaps a human-readable error message might be good here.
