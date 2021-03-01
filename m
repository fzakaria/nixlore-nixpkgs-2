From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umr: init at unstable-2021-02-18
Date: Mon, 01 Mar 2021 18:32:49 +0000
Message-ID: <114754.rc584954107@nixpkgs.nixlore.dev>
In-Reply-To: <114754.rc584876188@nixpkgs.nixlore.dev>
References: <114754@nixpkgs.nixlore.dev> <114754.rc584876188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114754#discussion_r584954107
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/umr/default.nix b/pkgs/development/misc/umr/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    libpciaccess
> +    llvmPackages.llvm
> +    ncurses
> +  ];
> +
> +  # Remove static libraries (there are no dynamic libraries in there)
> +  postInstall = ''
> +    rm -r $out/lib

No, seems like there is no such option. `umrcore` needs to be built as a dependency of `umr` and the `CMakeLists.txt` unconditionally install it.
I don’t know if there is a way to tell CMake to skip installing some targets.
