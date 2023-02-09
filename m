From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Foundationdb: package 7.1.26
Date: Thu, 09 Feb 2023 14:10:43 +0000
Message-ID: <215336.rc1101513286@nixpkgs.nixlore.dev>
In-Reply-To: <215336.patch.73ca83e965a2@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev> <215336.patch.73ca83e965a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336#discussion_r1101513286
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
> @@ -31,23 +32,28 @@ let
> [...]
> +            # Disable CMake warnings for project developers.
> +            "-Wno-dev"
> +
> +            # CMake Error at fdbserver/CMakeLists.txt:332 (find_library):
> +            # >   Could not find lz4_STATIC_LIBRARIES using the following names: liblz4.a
> +            "-DSSD_ROCKSDB_EXPERIMENTAL=FALSE"
> +
> +            # FoundationDB's CMake is hardcoded to pull in jemalloc as an external

Likewise, we can patch the build system to look for a system-provided jemalloc, but I don't know enough CMake to make that happen.
