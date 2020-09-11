From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support setting test-threads
Date: Fri, 11 Sep 2020 05:06:30 +0000
Message-ID: <97603.rc486775889@nixpkgs.nixlore.dev>
In-Reply-To: <97603.rc486353179@nixpkgs.nixlore.dev>
References: <97603@nixpkgs.nixlore.dev> <97603.rc486353179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97603#discussion_r486775889
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -29,6 +29,7 @@
>  , target ? null
>  , cargoVendorDir ? null
>  , checkType ? buildType
> +, singleTestThread ? false

Ok `enableParallelChecking` would be even better than. In this case we don't even need to introduce a new api. I don't think it is `ambiguous` because the semantic is the same and it is ether `make check` or `cargo test` that gets executed but never both at the same time. Also having the `enable*` prefix makes it consistent with other options that we have in stdenv, which makes it easier to identify as a reader that this is something that influence the builder (similiar to `dont*`)
