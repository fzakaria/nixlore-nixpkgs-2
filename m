From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.geonames: init at 0.3.0
Date: Tue, 11 Jul 2023 09:46:08 +0000
Message-ID: <241259.rc1259491848@nixpkgs.nixlore.dev>
In-Reply-To: <241259.rc1253831261@nixpkgs.nixlore.dev>
References: <241259@nixpkgs.nixlore.dev> <241259.rc1253831261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241259#discussion_r1259491848
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DWANT_DOC=${lib.boolToString withDocumentation}"
> +    "-DWANT_DEMO=${lib.boolToString withExamples}"
> +    "-DWANT_TESTS=${lib.boolToString finalAttrs.doCheck}"
> +    # Keeps finding & using glib-compile-resources from buildInputs otherwise
> +    "-DCMAKE_PROGRAM_PATH=${lib.makeBinPath [ buildPackages.glib.dev ]}"

Do you maybe have `riscv64-linux` in your `boot.binfmt.emulatedSystems` so you can execute risc-v binaries on your system? I think that would cause it to "work".

> Warning: the builder can execute all emulated systems within the same build, which introduces impurities in the case of cross compilation.

I have `aarch64-linux` in mine, and cross-compiling for that likely "works" without `CMAKE_PROGRAM_PATH` because of it.
