From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Mon, 27 Mar 2023 08:33:33 +0000
Message-ID: <221851.rc1148969265@nixpkgs.nixlore.dev>
In-Reply-To: <221851.rc1148096106@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.rc1148096106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1148969265
X-GitHub-Login: Ma27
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

Sorry, my mistake! I confused this suggestion with the isDarwin-part below (where concatenation doesn't make sense).

In fact I already fixed this and because we don't have any trailing newlines in the drv here (in the previous version there was always one newline at the end of `postPatch` which caused a rebuild of the non-JIT packages on this branch which is why this used to point against staging), we actually saved some rebuilds (that's why this PR points to master again).
