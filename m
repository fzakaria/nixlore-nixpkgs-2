From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: bindgen fixes
Date: Wed, 06 Apr 2022 08:35:56 +0000
Message-ID: <167499.rc843664281@nixpkgs.nixlore.dev>
In-Reply-To: <167499.patch.ddef8a68cb5e@nixpkgs.nixlore.dev>
References: <167499@nixpkgs.nixlore.dev> <167499.patch.ddef8a68cb5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167499#discussion_r843664281
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -1,7 +1,7 @@
> -{ lib, stdenv, rustPlatform, Security }:
> +{ lib, stdenv, rustPlatform, Security, asNightly ? false }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "rustfmt";
> +  pname = if asNightly then "rustfmt-nightly" else "rustfmt";

```suggestion
  pname = "rustfmt" + lib.optionalString asNightly "-nightly";
```

?
