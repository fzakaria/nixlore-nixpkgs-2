From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Fri, 09 Dec 2022 22:48:38 +0000
Message-ID: <191698.c1344860295@nixpkgs.nixlore.dev>
In-Reply-To: <191698@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#issuecomment-1344860295
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I don't know why, but it keeps complaining

```
error: Function called without required argument "clang-tools-extra_src" at /run/media/root/data-btrfs/shamrock-shared/targets/Projects/NixOS/nixpkgs_optparse/pkgs/development/compilers/llvm/5/clang/default.nix:1
```
and
```
error: Function called without required argument "llvm_meta" at /run/media/root/data-btrfs/shamrock-shared/targets/Projects/NixOS/nixpkgs_optparse/pkgs/development/compilers/llvm/14/clang/default.nix:1
```

I just specify
```
clang-tools = callPackage ../common/clang-tools {
  inherit (tools) clang-unwrapped;
};
```
as other packages in llvmPackages_5 does.
