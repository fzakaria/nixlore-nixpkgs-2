From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: make packagePlatforms respect badPlatforms
Date: Sun, 19 Jun 2022 12:05:46 +0000
Message-ID: <178143.c1159706152@nixpkgs.nixlore.dev>
In-Reply-To: <178143@nixpkgs.nixlore.dev>
References: <178143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178143#issuecomment-1159706152
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Thanks.

I confirmed this by loading `./pkgs/top-level/release-haskell.nix` into `nix repl` and confirming that there is a job created for `haskellPackages.VulkanMemoryAllocator.x86_64-darwin` on the current `haskell-updates` branch (commit 26bad79276f7e89cf0e6ecb2bbafa026fd27ec80):

```console
$ nix repl
nix-repl> x = import ./pkgs/top-level/release-haskell.nix {}
nix-repl> x.haskellPackages.VulkanMemoryAllocator.x86_64-darwin
error: Failed to evaluate VulkanMemoryAllocator-0.10: «unsupported»: is not supported on ‘x86_64-darwin’
```

And then with the source from from this PR doing the same thing:

```console
$ nix repl
nix-repl> x = import ./pkgs/top-level/release-haskell.nix {}
nix-repl> x.haskellPackages.VulkanMemoryAllocator.x86_64-darwin 
error: attribute 'x86_64-darwin' missing
```

LGTM, thanks!
