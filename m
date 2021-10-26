From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 26 Oct 2021 16:12:04 +0000
Message-ID: <142860.rc736707427@nixpkgs.nixlore.dev>
In-Reply-To: <142860.rc736611076@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev> <142860.rc736611076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r736707427
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation (rec {
>      # Darwin; others time it installs as a .dylib.  I haven't yet figured out
>      # what causes this difference.
>    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    for file in $out/lib/*.so* $out/lib/*.dylib* ; do
> +    for file in $out/lib/*.dylib* ; do

```suggestion
    for file in $out/lib/*${stdenv.hostPlatform.extensions.sharedLibrary} ; do
```

```
nix-repl> stdenv.hostPlatform.extensions.sharedLibrary
".so"
```
