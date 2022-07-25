From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `cargo build` returns linker cc not found
Date: Mon, 25 Jul 2022 14:39:03 +0000
Message-ID: <182812.c1194137923@nixpkgs.nixlore.dev>
In-Reply-To: <182812@nixpkgs.nixlore.dev>
References: <182812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182812#issuecomment-1194137923
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would always use `nix-shell` over installing gcc in in `environment.systemPackages`, because you won't be able to find added libraries/header files otherwise. You don't need to pass `gcc` to nix-shell, it is included in stdenv:

```
nix-shell -p rustc cargo
```

will give you compiler + linker.

```
nix-shell -p cargo rustc --run 'cargo build'
```

will also run the build command in this environment in just one line.

This article explains how the c infrastructure in nix differs from other systems: https://nixos.wiki/wiki/C
