From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Mon, 14 Sep 2020 13:08:32 +0000
Message-ID: <97444.rc487898023@nixpkgs.nixlore.dev>
In-Reply-To: <97444.patch.e6f871ce75d6@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev> <97444.patch.e6f871ce75d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#discussion_r487898023
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
> @@ -17,26 +18,21 @@ rustPlatform.buildRustPackage {
>  
>    buildAndTestSubdir = "crates/rust-analyzer";
>  
> -  cargoBuildFlags = lib.optional useJemalloc "--features=jemalloc";
> +  cargoBuildFlags = lib.optional useMimalloc "--features=mimalloc";

Note: Upstream PR in https://github.com/rust-analyzer/rust-analyzer/pull/5354
