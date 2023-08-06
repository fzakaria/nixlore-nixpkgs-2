From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Sun, 06 Aug 2023 17:56:41 +0000
Message-ID: <247022.c1666933377@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1666933377
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All packages except `bap` and its dependencies build now.

I fixed the hash for `streamable`, apparently a new commit was pushed to v0.16 branch in the meantime.

I also tested the build on x86_64-darwin.

Could I get some help in making `ocamlPackages.bap` use attributes defined in `ocamlPackages.janeStreet_0_15`? I have the following in `pkgs/top-level/ocaml-packages.nix`:

```nix
    bap = callPackage ../development/ocaml-modules/bap {
      inherit (pkgs.llvmPackages) llvm;
      inherit (janeStreet_0_15) core_kernel ppx_jane;
    };
```

I believe the issue is that libraries in `ocamlPackages.janeStreet_0_15` pick up build dependencies from outer scope, which contains 0.16 libraries. For example, running `nix-build ./ -A ocamlPackages.janeStreet_0_15.core_kernel` fails because it pulls in 0.16 libraries. How would I go about fixing this?
