From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/adapters.nix: add isStatic when static stdenv adapter is used
Date: Mon, 25 Jan 2021 20:15:50 +0000
Message-ID: <97047.c767085531@nixpkgs.nixlore.dev>
In-Reply-To: <97047@nixpkgs.nixlore.dev>
References: <97047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97047#issuecomment-767085531
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't like putting it in `stdenv` and not `hostPlatform`. I would rather just pass `crossSystem` in the darwin case too.

This results in:

```
Package ‘Xcode.app’ in /nix/store/a3n3hnskf2srvphnn13d1sql8ln2jq0d-source/pkgs/os-specific/darwin/xcode/default.nix:36 has an unfree license (‘unfree’), refusing to evaluate.

a) To temporarily allow unfree packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNFREE=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

Alternatively you can configure a predicate to whitelist specific packages:
  { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
      "Xcode.app"
    ];
  }

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

because of https://github.com/NixOS/nixpkgs/blob/5452d8d4d9d86a610c7b84f3a4bff4e0f4aecaf8/pkgs/top-level/all-packages.nix#L9672. I'm open to ideas - but I think this is the only way to get it working without having to get stdenv.hostPlatform != stdenv.buildPlatform gcc working on darwin.
