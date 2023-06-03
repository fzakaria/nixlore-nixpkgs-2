From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 00:27:47 +0000
Message-ID: <234859.rc1215034354@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1214879531@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1214879531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215034354
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  buildCommand = ''
> +    mkdir -p "$out/bin"
> +
> +    ln -s "${lib.getDev cctools-port}" "$dev"
> +    ln -s "${lib.getMan cctools-port}" "$man"
> +
> +    # Use the clang-integrated assembler instead of using `as` from cctools.

That’s actually copied from `darwin.binutils`, which has been using the integrated assembler on aarch64-darwin for a couple of years now (see #115167). Per that PR, Apple also uses the integrated assembler, so using it over the one in cctools would better match what Apple does in their toolchain.

`llvm-ar` appears to support the same flags and modifiers. I’ve not had to patch around it unlike `ranlib`.
