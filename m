From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 04 May 2022 03:20:02 +0000
Message-ID: <171418.rc864431938@nixpkgs.nixlore.dev>
In-Reply-To: <171418.patch.504d38ae7ba8@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.patch.504d38ae7ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r864431938
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
> @@ -14,7 +14,8 @@ let
>      then [ "--disable-lib32" "--enable-lib64" ]
>      else [];
>  
> -in stdenv.mkDerivation {
> +  crt = stdenv.hostPlatform.libc;
> +in assert crt == "ucrt" || crt == "msvcrt"; stdenv.mkDerivation {

I would instead do
```nix
meta.broken = !(lib.elem crt [ "msvcrt" "ucrt" ]);
```
for each of the `asset`s.
