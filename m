From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Wed, 02 Nov 2022 11:34:10 +0000
Message-ID: <198805.rc1011613294@nixpkgs.nixlore.dev>
In-Reply-To: <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1011613294
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -174,16 +173,12 @@ stdenv.mkDerivation rec {
> [...]
>      "-DARROW_FLIGHT_SQL=${if enableFlight then "ON" else "OFF"}"
>      "-DARROW_HDFS=ON"
>      "-DARROW_IPC=ON"
>      "-DARROW_JEMALLOC=${if enableJemalloc then "ON" else "OFF"}"
>      "-DARROW_JSON=ON"
> -    "-DARROW_PLASMA=ON"
> -    # Disable Python for static mode because openblas is currently broken there.
> -    "-DARROW_PYTHON=${if enableShared then "ON" else "OFF"}"

This is deprecated because of the move of the Python C++ API out of the C++ package.
