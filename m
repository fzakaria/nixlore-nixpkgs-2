From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Mon, 01 May 2023 15:47:27 +0000
Message-ID: <229166.rc1181671244@nixpkgs.nixlore.dev>
In-Reply-To: <229166.patch.398d374346c1@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev> <229166.patch.398d374346c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#discussion_r1181671244
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -483,6 +483,19 @@ in with passthru; stdenv.mkDerivation {
>      # bytecode compilations for the same reason - we don't want bytecode generated.
>      mkdir -p $out/share/gdb
>      sed '/^#!/d' Tools/gdb/libpython.py > $out/share/gdb/libpython.py
> +
> +    # Disable system-wide pip installation. See https://peps.python.org/pep-0668/.
> +    cat <<'EXTERNALLY_MANAGED' > $out/lib/${libPrefix}/EXTERNALLY-MANAGED
> +    [externally-managed]
> +    Error=To install Python packages system-wide, try 'nix-env -iA

```suggestion
    Error=To install Python packages system-wide, try `nix-shell -p 'python3.withPackages (ps: [ ps.xyz ])`
```
