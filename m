From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: 5.0.0 -> 6.0.0
Date: Fri, 29 Oct 2021 10:07:18 +0000
Message-ID: <143422.rc739106232@nixpkgs.nixlore.dev>
In-Reply-To: <143422.rc738866929@nixpkgs.nixlore.dev>
References: <143422@nixpkgs.nixlore.dev> <143422.rc738866929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143422#discussion_r739106232
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -91,7 +91,7 @@ in stdenv.mkDerivation rec {
>      "-DARROW_BUILD_STATIC=${if enableShared then "OFF" else "ON"}"
>      "-DARROW_BUILD_TESTS=ON"
>      "-DARROW_VERBOSE_THIRDPARTY_BUILD=ON"
> -    "-DARROW_DEPENDENCY_SOURCE=SYSTEM"
> +    "-DARROW_DEPENDENCY_SOURCE=AUTO"

I was able to retain `SYSTEM`, but that requires a patch due to some `cmake` idiosyncrasy I don't understand. I'm happy to revert back to `AUTO` if desired.
