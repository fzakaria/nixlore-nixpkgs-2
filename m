From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Fri, 24 Mar 2023 22:00:24 +0000
Message-ID: <221851.rc1148096106@nixpkgs.nixlore.dev>
In-Reply-To: <221851.patch.9f2b4357c144@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.patch.9f2b4357c144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1148096106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -99,6 +114,13 @@ let
> [...]
> +
> +      ${lib.optionalString jitSupport ''
> +        # Force lookup of jit stuff in $out instead of $lib
> +        substituteInPlace src/backend/jit/jit.c --replace pkglib_path \"$out/lib\"
> +        substituteInPlace src/backend/jit/llvm/llvmjit.c --replace pkglib_path \"$out/lib\"
> +        substituteInPlace src/backend/jit/llvm/llvmjit_inline.cpp --replace pkglib_path \"$out/lib\"
> +      ''}
>      '';

```suggestion
      substituteInPlace "src/common/config_info.c" --replace HARDCODED_PGXS_PATH "$out/lib"
    '' + lib.optionalString jitSupport ''
      # Force lookup of jit stuff in $out instead of $lib
      substituteInPlace src/backend/jit/jit.c --replace pkglib_path \"$out/lib\"
      substituteInPlace src/backend/jit/llvm/llvmjit.c --replace pkglib_path \"$out/lib\"
      substituteInPlace src/backend/jit/llvm/llvmjit_inline.cpp --replace pkglib_path \"$out/lib\"
    '';
```
