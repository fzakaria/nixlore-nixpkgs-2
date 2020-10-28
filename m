From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Wed, 28 Oct 2020 16:02:58 +0000
Message-ID: <101933.rc513566917@nixpkgs.nixlore.dev>
In-Reply-To: <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r513566917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,163 @@
> [...]
> +      arch = head (splitString "-" stdenv.system);
> +      march = { x86_64 = stdenv.hostPlatform.platform.gcc.arch or "x86-64"; i686 = "pentium4"; }.${arch}
> +              or (throw "unsupported architecture: ${arch}");
> +      # Julia requires Pentium 4 (SSE2) or better
> +      cpuTarget = { x86_64 = "x86-64"; i686 = "pentium4"; }.${arch}
> +                  or (throw "unsupported architecture: ${arch}");
> +      # Julia applies a lot of patches to its dependencies, so for now do not use the system LLVM
> +      # https://github.com/JuliaLang/julia/tree/master/deps/patches

```suggestion
    # Julia applies a lot of patches to its dependencies, so for now do not use the system LLVM
    # https://github.com/JuliaLang/julia/tree/master/deps/patches
```
