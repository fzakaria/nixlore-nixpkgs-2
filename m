From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{11,12,13,git}.libllvm: allow static build
Date: Fri, 31 Dec 2021 12:54:50 +0000
Message-ID: <152776.c1003369962@nixpkgs.nixlore.dev>
In-Reply-To: <152776@nixpkgs.nixlore.dev>
References: <152776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152776#issuecomment-1003369962
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The magic incantation

```
nix-shell -E 'with import ./. {}; (pkgsStatic.llvmPackages_11.stdenv.override { cc = pkgsStatic.llvmPackages_11.stdenv.cc.override { bintools = pkgsStatic.llvmPackages_11.bintools; }; }).mkDerivation { name = "shell"; }'
```

with this PR gives you a shell in which `$CC` is a statically linked version of `clang` , capable of producing statically linked executables (only due to the specific configuration of the package sets `targetPlatform`).
