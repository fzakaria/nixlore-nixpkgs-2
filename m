From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Staging cleanup
Date: Thu, 16 Dec 2021 05:35:09 +0000
Message-ID: <145405.rc770236767@nixpkgs.nixlore.dev>
In-Reply-To: <145405.patch.134a53482ddf@nixpkgs.nixlore.dev>
References: <145405@nixpkgs.nixlore.dev> <145405.patch.134a53482ddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145405#discussion_r770236767
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
> @@ -41,12 +44,12 @@ let self = stdenv.mkDerivation rec {
> [...]
> -    ++ optional (stdenv.isDarwin && stdenv.is64bit) "ABI=64"
> +  ] ++ lib.optional (cxx && stdenv.isDarwin) "CPPFLAGS=-fexceptions"
> +    ++ lib.optional (stdenv.isDarwin && stdenv.is64bit) "ABI=64"
>      # to build a .dll on windows, we need --disable-static + --enable-shared
>      # see https://gmplib.org/manual/Notes-for-Particular-Systems.html
> -    ++ optional (!withStatic && stdenv.hostPlatform.isWindows) "--disable-static --enable-shared"
> -    ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-assembly";
> +    ++ lib.optional (!withStatic && stdenv.hostPlatform.isWindows) "--disable-static --enable-shared"

Currently does not make a difference but it might be nice to make them a separate list items for once we switch to `_structuredAttrs`:

```suggestion
    ++ lib.optionals (!withStatic && stdenv.hostPlatform.isWindows) [
      "--disable-static"
      "--enable-shared"
    ]
```
