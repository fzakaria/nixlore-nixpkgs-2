From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm-opencl-icd: init at 3.5.0
Date: Mon, 13 Jul 2020 16:29:41 +0000
Message-ID: <92914.rc453776393@nixpkgs.nixlore.dev>
In-Reply-To: <92914.patch.e492cd92a918@nixpkgs.nixlore.dev>
References: <92914@nixpkgs.nixlore.dev> <92914.patch.e492cd92a918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92914#discussion_r453776393
X-GitHub-Login: acowley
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

Can we automate the version number part of this path? It is a nuisance to maintain because we get version bumps independent of public releases, requiring that a person make sure this line is in sync with wherever the rocm fork is with respect to upstream's development branch.
