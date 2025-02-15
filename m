From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation issue with linker search paths
Date: Sat, 15 Feb 2025 14:22:28 +0000
Message-ID: <139966.c2660945252@nixpkgs.nixlore.dev>
In-Reply-To: <139966@nixpkgs.nixlore.dev>
References: <139966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139966#issuecomment-2660945252
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have been able to build Rust targeting Windows with this

```nix
{
  contents = [
    rust-toolchain
    pkgs.stdenv.cc
    (pkgs.pkgsCross.mingwW64.stdenv.cc.override ({
      extraBuildCommands = ''
        printf '%s' '-L ${pkgs.pkgsCross.mingwW64.windows.mingw_w64_pthreads}/lib' >>$out/nix-support/cc-ldflags
      '';
    }))
  ];
}
```

https://gitlab.com/pinage404/git-gamble/-/blob/ac671d9fa2bd880e2adb596718facdb5f0519cb3/nix/packages/container-image-rust-windows/default.nix#L27
