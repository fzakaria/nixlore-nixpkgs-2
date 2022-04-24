From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Sun, 24 Apr 2022 12:12:30 +0000
Message-ID: <168745.c1107828831@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1107828831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: `magma.cudaPackages == cudaPackages`

I've actually just noticed a bug with the original expression.
Evaluating `passthru` attributes of `pytorchWithCuda` on `master`[^1] triggers evaluation of `cudatoolkit`, resulting in an error:

[^1]: master is at `97eb40e0f8a9ec4e7306645dfc446f3cb4b9eed4` at the moment

```bash
❯ nix eval --impure --expr '((builtins.getFlake github:NixOS/nixpkgs/master).legacyPackages.x86_64-linux.python3Packages.pytorch).cudaSupport'
false
❯ nix eval --impure --expr '((builtins.getFlake github:NixOS/nixpkgs/master).legacyPackages.x86_64-linux.python3Packages.pytorchWithCuda).cudaSupport'
error: Package ‘cudatoolkit-11.6.1’ ... has an unfree license (‘unfree’), refusing to evaluate
```

This happens because of the following line in `master`:
```nix
assert !cudaSupport || magma.cudatoolkit == cudatoolkit;
```

So, just to verify, in this PR we don't seem to be repeating that same error, although the whole thing kind of smells

```bash
❯ nix eval --impure --expr '((builtins.getFlake (toString ./.)).legacyPackages.x86_64-linux.python3Packages.pytorch).cudaSupport'
false
❯ nix eval --impure --expr '((builtins.getFlake (toString ./.)).legacyPackages.x86_64-linux.python3Packages.pytorchWithCuda).cudaSupport'
true
```
