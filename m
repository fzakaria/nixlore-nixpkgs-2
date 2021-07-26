From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Mon, 26 Jul 2021 20:12:40 +0000
Message-ID: <126032.rc676910626@nixpkgs.nixlore.dev>
In-Reply-To: <126032.patch.d0644c2bee4a@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.patch.d0644c2bee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r676910626
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1057,7 +1057,55 @@ The `validatePkgConfig` hook validates all pkg-config (`.pc`) files in a package
> [...]
> +
> +##### cmakeFlags
> +
> +Flags passed to cmake. `cmakeFlags = "-DBUILD_SHARED_LIB=ON -DENABLE_LTO=ON";`
> +
> +##### cmakeFlagsArray
> +
> +Flag array passed to cmake. `cmakeFlagsArray = [ "-DBUILD_SHARED_LIB=ON" "-DENABLE_LTO=ON" ];`

When grepping through the codebase `cmakeFlagsArray` seems to only be used in other contexts than described here such as `cmakeFlagsArray+=(-DCMAKE_EXE_LINKER_FLAGS="-ltbb -lcurl")` and never in the form as described here. Actually `cmakeFlags` is most often not a string, but a list of strings. It seems these docs don't match with how it's really used.
