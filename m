From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Wed, 28 Jul 2021 05:48:09 +0000
Message-ID: <126032.rc677991504@nixpkgs.nixlore.dev>
In-Reply-To: <126032.rc676910626@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.rc676910626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r677991504
X-GitHub-Login: jonringer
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

it will still get stringified correctly:
```
toString ([ "a" "b"])
"a b"
```

just because my example isn't comprehensive, doesn't mean it's better than what existed... which was nothing
