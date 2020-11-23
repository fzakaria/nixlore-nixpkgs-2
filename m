From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix broken rpath on Darwin
Date: Mon, 23 Nov 2020 19:55:48 +0000
Message-ID: <104593.rc528959711@nixpkgs.nixlore.dev>
In-Reply-To: <104593.patch.a775974c8ac7@nixpkgs.nixlore.dev>
References: <104593@nixpkgs.nixlore.dev> <104593.patch.a775974c8ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104593#discussion_r528959711
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -103,8 +103,10 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  # version string may have 3 elements; dynamic library naming only contains the first 2
> +  dylib_version = with builtins; elemAt (match "([0-9]+\.[0-9]+).*" version) 0;
>    preFixup = lib.optionalString stdenv.isDarwin ''
> -    install_name_tool -change libgs.dylib.${version} $out/lib/libgs.dylib.${version} $out/bin/gs
> +    install_name_tool -change libgs.dylib.${dylib_version} $out/lib/libgs.dylib.${dylib_version} $out/bin/gs

```suggestion
    install_name_tool -change libgs.dylib.$dylib_version $out/lib/libgs.dylib.$dylib_version $out/bin/gs
```
