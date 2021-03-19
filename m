From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 12
Date: Fri, 19 Mar 2021 14:20:19 +0000
Message-ID: <116629.c802867905@nixpkgs.nixlore.dev>
In-Reply-To: <116629@nixpkgs.nixlore.dev>
References: <116629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116629#issuecomment-802867905
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/top-level/all-packages.nix: llvm = llvm_10;` match is a bit out of context:
```
  faust2 = callPackage ../applications/audio/faust/faust2.nix {
    llvm = llvm_10;
  };
```

We have `llvmPackages_latest = llvmPackages_11;` so everything should be fine.

@kvtb ok, thanks for that information! If I understand that correctly you've tried compiling `chromiumBeta` or `chromiumDev` with #116646 and it requires cherry-picking https://github.com/llvm/llvm-project/commit/81a9707723845a5b880245da24633c519493205c as well (which would be unfortunate because that commit might not be part of the final release; they don't seem to have a dedicated branch for the LLVM 12 release and I don't know where/how/if they track and provide that information - **Edit:** Oh, they have a `release/12.x` branch (the GitHub UI doesn't seem show all branches that a commit is part of) but https://github.com/llvm/llvm-project/commit/81a9707723845a5b880245da24633c519493205c wasn't cherry-picked so far).
