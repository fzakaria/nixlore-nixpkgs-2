From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: unstable-2021-04-02 -> 1.18.0, (co-)maintain
Date: Thu, 02 Jun 2022 12:37:27 +0000
Message-ID: <173136.rc887902789@nixpkgs.nixlore.dev>
In-Reply-To: <173136.patch.9332a7c99c0b@nixpkgs.nixlore.dev>
References: <173136@nixpkgs.nixlore.dev> <173136.patch.9332a7c99c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173136#discussion_r887902789
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -1,41 +1,29 @@
> [...]
> -    # https://github.com/ispc/ispc/pull/2055
> -    (fetchpatch {
> -      url = "https://github.com/erictapen/ispc/commit/338119b2f4e11fcf0b0852de296c320928e572a2.patch";
> -      sha256 = "sha256-+RqDq1LMWomu/K4SgK0Nip47b1RwyM6W0cTSNGD4+m4=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [ cmake which m4 bison flex python3 llvmPackages.llvm.dev ];

`libllvm.dev` makes it clearer that this is for `llvm-config` / `llvm-config-native` the exception where we wouldn't want to take LLVM from `buildPackages`. Adding a comment may also not hurt…

```suggestion
  nativeBuildInputs = [ cmake which m4 bison flex python3 llvmPackages.libllvm.dev ];
```
