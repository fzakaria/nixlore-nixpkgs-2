From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Tue, 16 Feb 2021 06:38:31 +0000
Message-ID: <113193.rc576579640@nixpkgs.nixlore.dev>
In-Reply-To: <113193.rc576574481@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.rc576574481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r576579640
X-GitHub-Login: Mic92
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

The variable is defined above, should this not clear up things?
