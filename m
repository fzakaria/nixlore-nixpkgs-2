From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 26 Mar 2023 21:31:28 +0000
Message-ID: <209870.rc1148650444@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1148650444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -580,8 +654,8 @@ in
> [...]
>      # which applies here as well.
>      assert        isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
> -    assert isBuiltByBootstrapFilesCompiler prevStage.${localSystem.libc};
> -    assert isBuiltByBootstrapFilesCompiler prevStage.gcc-unwrapped;
> +    assert        isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
> +    assert        isBuiltByNixpkgsCompiler prevStage.gcc-unwrapped;
>      assert        isBuiltByNixpkgsCompiler prevStage.coreutils;
>      assert        isBuiltByNixpkgsCompiler prevStage.gnugrep;

```
    assert isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
    assert isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
    assert isBuiltByNixpkgsCompiler prevStage.gcc-unwrapped;
    assert isBuiltByNixpkgsCompiler prevStage.coreutils;
    assert isBuiltByNixpkgsCompiler prevStage.gnugrep;
```
