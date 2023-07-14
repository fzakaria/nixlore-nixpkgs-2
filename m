From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccacheStdenv: `replaceStdenv = ccacheStdenv` cause llvmPackages.stdenv could not find clang
Date: Fri, 14 Jul 2023 05:58:38 +0000
Message-ID: <243397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243397
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Once `config.nixpkgs.config.replaceStdenv = { pkgs }: pkgs.ccacheStdenv;` was set, packages using `llvmPackages.stdenv.mkDerivation` could not found `clang`.

### Steps To Reproduce

1. Create a simple `clang-hello` derivation in nixpkgs:

```nix
config.nixpkgs.overlays = [(final: prev:
{
	clang-hello = final.callPackage { llvmPackages }: llvmPackages.stdenv.mkDerivation
	{
		pname = "clang-hello";
		version = "0";
		phases = [ "installPhase" ];
		installPhase = "clang --version > $out";
	}
})];
```

2. Build the derivation, it works fine.
3. Set `config.nixpkgs.config.replaceStdenv = { pkgs }: pkgs.ccacheStdenv;` in system config, and rebuild the derivation, it fails with:

```bash
> /nix/store/b6538j7qiin0zdv8pz2j7yrxa2g6mlk4-stdenv-linux/setup: line 1596: clang: command not found
```

A flake to demonstrate the issue is available at [my github repo](https://github.com/CHN-beta/nixos/tree/ccache-bug-report). To reproduce:

```bash
nix build .#nixosConfigurations.good-config.pkgs.clang-hello # works fine
nix build .#nixosConfigurations.bad-config.pkgs.clang-hello # fails
```

### Expected behavior

clang should be found while running `nix build .#nixosConfigurations.bad-config.pkgs.clang-hello`. That is, it should cussess or failed with "could not visit /var/cache/ccache" etc, but not "clang: command not found".

### Notify maintainers

@kira-bruneau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243397
