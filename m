From: "cadkin" <cadkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Mon, 01 May 2023 18:59:31 +0000
Message-ID: <223254.rc1181805023@nixpkgs.nixlore.dev>
In-Reply-To: <223254.rc1181654227@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev> <223254.rc1181654227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#discussion_r1181805023
X-GitHub-Login: cadkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --suffix PATH               : "${llvmPackages.clang}/bin/"                            \
> +      --suffix CPATH              : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
> +      --suffix CPATH              : "${llvmPackages.clang}/resource-root/include"           \
> +      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libcxx-cxxflags)" \
> +      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
> +      --suffix CPLUS_INCLUDE_PATH : "${llvmPackages.clang}/resource-root/include"
> +
> +    wrapProgram $out/bin/clazy-standalone \

No it doesn't - the `clazy` program is really just a wrapper script around a call to clang++, so it needs clang in its path. Compared to `clazy-standalone` which is independent of the clang++ executable.
