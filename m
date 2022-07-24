From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: init at unstable-2022-07-20
Date: Sun, 24 Jul 2022 17:53:16 +0000
Message-ID: <182432.rc928292037@nixpkgs.nixlore.dev>
In-Reply-To: <182432.rc928272226@nixpkgs.nixlore.dev>
References: <182432@nixpkgs.nixlore.dev> <182432.rc928272226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182432#discussion_r928292037
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    description = "A browser using the SerenityOS LibWeb engine with a Qt GUI";
> +    homepage = "https://github.com/awesomekling/ladybird";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ fgaz ];
> +    # SerenityOS only works on x86, and can only be built on unix systems
> +    platforms = intersectLists platforms.unix (platforms.x86_64 ++ platforms.i686);
> +    # We use patchelf in preFixup
> +    broken = !gcc11Stdenv.isLinux;

It doesn't:
```
nix-repl> with (import <nixpkgs> {}).lib; intersectLists platforms.unix (platforms.x86_64 ++ platforms.i686)
[ "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-solaris" "x86_64-linux" "x86_64-netbsd" "x86_64-openbsd" "x86_64-redox" "i686-cygwin" "i686-darwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-openbsd" ]
```
Furthermore, `platforms` and `broken` have different meanings.

edit: even if we coalesce `platform` and `broken`:
```
nix-repl> with (import <nixpkgs> {}).lib; intersectLists platforms.linux (platforms.x86_64 ++ platforms.i686)
[ "x86_64-linux" "i686-linux" ]
```
