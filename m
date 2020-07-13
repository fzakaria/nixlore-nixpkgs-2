From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm-opencl-icd: init at 3.5.0
Date: Mon, 13 Jul 2020 18:04:16 +0000
Message-ID: <92914.rc453833079@nixpkgs.nixlore.dev>
In-Reply-To: <92914.rc453776393@nixpkgs.nixlore.dev>
References: <92914@nixpkgs.nixlore.dev> <92914.rc453776393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92914#discussion_r453833079
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +in rec {
> +  clang = wrapCCWith rec {
> +    cc = clang-unwrapped;
> +    extraBuildCommands = ''
> +      rsrc="$out/resource-root"
> +      mkdir "$rsrc"
> +      ln -s "${cc}/lib/clang/11.0.0/include" "$rsrc"

Changed this to get the version from `clang` itself.
