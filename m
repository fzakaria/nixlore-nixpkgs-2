From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Fri, 06 Oct 2023 08:53:07 +0000
Message-ID: <212119.rc1348436742@nixpkgs.nixlore.dev>
In-Reply-To: <212119.r1661411179@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.r1661411179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1348436742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    buildInputs = [ llvmPackages_16.clang llvmPackages_16.libllvm.dev elfutils zlib ];
> +
> +    buildPhase = ''
> +      make -C src
> +    '';
> +
> +    installPhase = ''
> +      # dir structure compatible with `build.rs` from upstream

```suggestion
      # We don't use the default `make install` because we are looking to create a 
      # directory structure compatible with `build.rs` of `ecc`.
```
