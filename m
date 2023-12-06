From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Wed, 06 Dec 2023 20:23:10 +0000
Message-ID: <258614.c1843632352@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1843632352
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Testing Time: 635.73s
  Unsupported      :  2084
  Passed           :  1878
  Expectedly Failed:   175
  Failed           : 44650
```

`llvm-lit-cfg-add-libs-to-dylib-path.patch` should still be there, it actually applies with minor changes (e.g. `'` -> `"`). The modified patch can be found [here](https://gist.github.com/wegank/0fa6c95ffe10ab797299cd9a0787aa76). After applying it, the build completes successfully.

```bash
$ nix-build -A llvmPackages_17.clang
/nix/store/8a7n24yi3mgm3wfqn3na08w4v3rd5chk-clang-wrapper-17.0.2
$ result/bin/clang --version
clang version 17.0.2
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/pwv1glmjylwnppk2ffsg3xwiqd8jkxx4-clang-17.0.2/bin
```
