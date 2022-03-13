From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: enable RLBox sandboxing
Date: Sun, 13 Mar 2022 20:24:15 +0000
Message-ID: <163484.rc825499309@nixpkgs.nixlore.dev>
In-Reply-To: <163484.patch.47ca51cba9d9@nixpkgs.nixlore.dev>
References: <163484@nixpkgs.nixlore.dev> <163484.patch.47ca51cba9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163484#discussion_r825499309
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
> @@ -1,31 +1,46 @@
> [...]
> +  # clang-13: error: argument unused during compilation: '-rtlib=compiler-rt' [-Werror,-Wunused-command-line-argument]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "-Werror" ""
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = [
> +    "-I/build/source/sysroot/include"

That will break if someone has no build sandbox enabled.
Maybe do something like:

```
preBuild = ''
  export NIX_CFLAGS_COMPILE=$(pwd)/sysroot/include
'';
```
