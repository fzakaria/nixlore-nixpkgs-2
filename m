From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Wed, 17 Feb 2021 15:47:48 +0000
Message-ID: <113193.rc577723044@nixpkgs.nixlore.dev>
In-Reply-To: <113193.rc576574481@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.rc576574481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r577723044
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rls/default.nix b/pkgs/development/compilers/rust/rls/default.nix
> @@ -14,7 +14,7 @@ rustPlatform.buildRustPackage {
>  
>    preBuild = ''
>      # client tests are flaky
> -    rm tests/client.rs
> +    rm $buildAndTestSubdir/tests/client.rs

Now uses string interpolation to make this a bit more explicit. Does that address your concern?
