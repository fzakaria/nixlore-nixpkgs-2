From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Thu, 08 Jun 2023 01:44:31 +0000
Message-ID: <157070.c1581766217@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1581766217
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I found a much nicer solution for my use cases: patching the `nixpkgs` input in `flake.nix` before building the system. This uses `patchChannel` from `flake-utils-plus` with a little wrapper to make it work nicely with `nixosSystem`:

```nix
let
  patches = [
    ./fix-something.patch
    # can also use fetchpatch
  ];
  patchNixpkgs = system: input: patches:
    let
      source = flake-utils-plus.lib.patchChannel system input patches;
      flake = import "${source}/flake.nix";
      outputs = flake.outputs { self = patched; };
      patched = outputs // {
        inherit outputs;
        outPath = "${source}";
      };
    in patched;
  patchedNixpkgs = patchNixpkgs "x86_64-linux" nixpkgs patches;
in
  patchedNixpkgs.lib.nixosSystem {
    modules = [
      # ordinary system modules here
    ];
  }
```

It works great! Before 23.05, I had something like 30 patches pulled from unstable on top of 22.11. I still have a few.
