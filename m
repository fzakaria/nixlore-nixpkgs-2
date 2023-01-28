From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxopt: use openblas for darwin
Date: Sat, 28 Jan 2023 19:55:26 +0000
Message-ID: <212983.c1407473952@nixpkgs.nixlore.dev>
In-Reply-To: <212983@nixpkgs.nixlore.dev>
References: <212983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212983#issuecomment-1407473952
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You add a missing package because of darwin breakage and yet you indicate only building it on x86_64-linux.
> 
> ```
> cvxopt-x86_64-darwin> ld: warning: directory not found for option '-L/nix/store/fck3pp9p2l13xjxsj4gdj6llcm8mydx0-tzdata-2022g/lib'
> cvxopt-x86_64-darwin> ld: library not found for -lblas
> cvxopt-x86_64-darwin> clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
> cvxopt-x86_64-darwin> error: command '/nix/store/ahk80g4lqv6qh2jk2p0ggzq9rv4bn225-clang-wrapper-11.1.0/bin/clang' failed with exit code 1
> ```
> 
> ```
> cvxopt-aarch64-darwin> ld: library not found for -lblas
> cvxopt-aarch64-darwin> clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
> cvxopt-aarch64-darwin> error: command '/nix/store/bwscr98440mhhlg556fqhp5ll2fxnfic-clang-wrapper-11.1.0/bin/clang' failed with exit code 1
> ```

Well it isn't really missing but yes I was hoping ofborg did, or could perform, darwin evaluations. I'm unfortunately unsure how to interpret the ofborg-eval, so consider this WIP until I can perform darwin testing.
