From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 29 Aug 2020 15:39:31 +0000
Message-ID: <94969.rc479661287@nixpkgs.nixlore.dev>
In-Reply-To: <94969.rc479659234@nixpkgs.nixlore.dev>
References: <94969@nixpkgs.nixlore.dev> <94969.rc479659234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94969#discussion_r479661287
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -10,37 +9,41 @@
> [...]
> -    stdenv.lib.optionals linkStatic [ "--enable-static" "--disable-shared" ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  postInstall = let
> +      ext = stdenv.hostPlatform.extensions.sharedLibrary;
> +    in ''
> +    moveToOutput bin $bin
> +    ln -s libbz2${ext}.1.0 libbz2${ext}.1

this used to be the case, but either works fine

```
-r-xr-xr-x 1 root nixbld 77168 Jan  1  1970 libbz2.1.dylib
lrwxr-xr-x 1 root nixbld    14 Jan  1  1970 libbz2.dylib -> libbz2.1.dylib
-r-xr-xr-x 1 root nixbld   944 Jan  1  1970 libbz2.la
```
