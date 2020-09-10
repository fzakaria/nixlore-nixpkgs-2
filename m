From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support setting test-threads
Date: Thu, 10 Sep 2020 20:48:06 +0000
Message-ID: <97603.rc486624305@nixpkgs.nixlore.dev>
In-Reply-To: <97603.rc486353179@nixpkgs.nixlore.dev>
References: <97603@nixpkgs.nixlore.dev> <97603.rc486353179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97603#discussion_r486624305
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -29,6 +29,7 @@
>  , target ? null
>  , cargoVendorDir ? null
>  , checkType ? buildType
> +, singleTestThread ? false

There is an `enableParallelChecking` option used in a couple of places but I thought it might be ambiguous in this case as we would only be using it to set `test-threads=1` and not `cargo test -j 1` as well.
