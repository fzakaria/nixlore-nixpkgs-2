From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 00:39:08 +0000
Message-ID: <234859.rc1215040732@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1214888422@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1214888422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215040732
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  outputs = [ "out" "dev" "man" ];
> +
> +  buildCommand = ''
> +    mkdir -p "$out/bin"
> +
> +    ln -s "${lib.getDev cctools-port}" "$dev"
> +    ln -s "${lib.getMan cctools-port}" "$man"

Libsystem expects to find `include/mach-o` in cctools.dev. I can modify Libsystem to explicitly use `cctools-port.dev` instead to get the headers if that makes more sense. Eventually, it should use cctools-apple, but we’d need to update and make it actually build (which the new version of `ld64` doesn’t even on x86_64-darwin).

For the man pages, I can symlink them from their sources.
