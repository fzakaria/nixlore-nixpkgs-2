From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Fri, 07 Apr 2023 12:55:31 +0000
Message-ID: <225152.c1500264419@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1500264419
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The treesitter build fails for me with:
```
error: builder for '/nix/store/fpbb0vpl6dsbcl07rha38b1ni4r8wis6-tree-sitter-0.20.8.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling tree-sitter-highlight v0.20.1 (/private/tmp/nix-build-tree-sitter-0.20.8.drv-0/source/highlight)
       >    Compiling tree-sitter-config v0.19.0 (/private/tmp/nix-build-tree-sitter-0.20.8.drv-0/source/cli/config)
       > error: linking with `/nix/store/cy78am69kj3d2r286rd7wg0cv48gqa3z-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
       ... ///massive linker error
       >   = note: ld: framework not found CoreServices
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `tree-sitter-cli` due to previous error
       For full logs, run 'nix log /nix/store/fpbb0vpl6dsbcl07rha38b1ni4r8wis6-tree-sitter-0.20.8.drv'.
error: 1 dependencies of derivation '/nix/store/jrfpcsii6il38cwdkvzk9334pk5g6axb-neovim-unwrapped-0.9.0.drv' failed to build
```

I think we need to add `CoreServices` to treesitter if it's on a mac.
