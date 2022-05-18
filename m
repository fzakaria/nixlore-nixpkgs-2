From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Wed, 18 May 2022 22:00:52 +0000
Message-ID: <157129.rc876416945@nixpkgs.nixlore.dev>
In-Reply-To: <157129.patch.5e3d09b3b0b4@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev> <157129.patch.5e3d09b3b0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#discussion_r876416945
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,60 +1,140 @@
> [...]
> +    ln -s ${lib.getBin lld}/bin/wasm-ld $out/libexec/tinygo/wasm-ld-${llvmMajor}
> +    ln -s ${gdb}/bin/gdb $out/libexec/tinygo/gdb-multiarch
> +  '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    substituteInPlace Makefile \
> +      --replace "./build/tinygo" "${buildPackages.tinygo}/bin/tinygo"
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    sed -i "s/curses/ncurses/g" vendor/tinygo.org/x/go-llvm/llvm_config_darwin*
> +  '';

Ofborg is probably unhappy about this.
