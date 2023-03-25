From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Sat, 25 Mar 2023 10:37:53 +0000
Message-ID: <221851.rc1148346742@nixpkgs.nixlore.dev>
In-Reply-To: <221851.rc1148096845@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.rc1148096845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1148346742
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -109,27 +131,56 @@ let
> [...]
> +            # Stop lib depending on the -dev output of llvm
> +            rpath=$(patchelf --print-rpath $out/lib/llvmjit.so)
> +            nuke-refs -e $out $out/lib/llvmjit.so
> +            # Restore the correct rpath
> +            patchelf $out/lib/llvmjit.so --set-rpath "$rpath"
> +          ''}
> +        ''}
>        '';

This one is actually reasonable because it should save us a few rebuilds.
