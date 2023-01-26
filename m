From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: 1.8.2 -> 1.8.3
Date: Thu, 26 Jan 2023 03:06:01 +0000
Message-ID: <212206.rc1087403551@nixpkgs.nixlore.dev>
In-Reply-To: <212206.rc1087394443@nixpkgs.nixlore.dev>
References: <212206@nixpkgs.nixlore.dev> <212206.rc1087394443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212206#discussion_r1087403551
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
> @@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
>      # this part of the test would normally fail because it attempts to configure a CMake project that uses find_package on itself
>      # this patch makes drogon and trantor visible to the test
>      ./fix_find_package.patch
> +
> +    # avoid race condition
> +    ./no_parallel_test.patch

To my understanding `enableParallelChecking` works by passing flags to well-known tools, right?  Drogon uses it's own custom testing framework so I don't think this flag would have any effect in this circumstance.  The default thread pool size is determined by `std::thread::hardware_concurrency` which (I think) is unaffected by this option.
