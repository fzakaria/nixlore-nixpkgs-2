From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 14:20:04 +0000
Message-ID: <129289.rc663967576@nixpkgs.nixlore.dev>
In-Reply-To: <129289.patch.a666b155725d@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.patch.a666b155725d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r663967576
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/argp-standalone/default.nix b/pkgs/development/libraries/argp-standalone/default.nix
> @@ -33,7 +33,11 @@ stdenv.mkDerivation {
>  
>    patchFlags = lib.optional stdenv.hostPlatform.isDarwin "-p0";
>  
> -  preConfigure = lib.optionalString stdenv.hostPlatform.isLinux "export CFLAGS='-fgnu89-inline'";
> +  # For currently unknown reason, `-fPIC` has to be passed explicitly, otherwise
> +  # downstream software like `elfutils` will get `recompile errors like:
> +  #     libargp.a(argp-help.o): relocation R_X86_64_PC32 against symbol `program_invocation_short_name' can not be used when making a shared object; recompile with -fPIC
> +  # It seems that nixpkgs's on-by-default `-fFPIC` is not in effect here.

```suggestion
  # It seems that nixpkgs's on-by-default `-fPIC` is not in effect here.
```
