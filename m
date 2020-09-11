From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support setting test-threads
Date: Fri, 11 Sep 2020 05:12:47 +0000
Message-ID: <97603.rc486777559@nixpkgs.nixlore.dev>
In-Reply-To: <97603.rc486353179@nixpkgs.nixlore.dev>
References: <97603@nixpkgs.nixlore.dev> <97603.rc486353179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97603#discussion_r486777559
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

Sorry but I think using `enableParallel{Checking,Testing}` is really unclear when all we are doing is setting the `rust` specific `test-theads` option.
