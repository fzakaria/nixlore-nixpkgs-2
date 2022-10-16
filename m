From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hy` with `nix run` and packages which depend on `hy` cannot find `hy` binary
Date: Sun, 16 Oct 2022 11:45:04 +0000
Message-ID: <194988.c1279952822@nixpkgs.nixlore.dev>
In-Reply-To: <194988@nixpkgs.nixlore.dev>
References: <194988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194988#issuecomment-1279952822
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I could reproduce your case with nixos-22.05, on master, in both cases, I get dropped to a python shell, not a hy shell.

Here is a version of your flake that overrides the `meta.mainProgram` so that you land in a hy repl.

```nix
{
  # if we dont specify inputs, we take values out of the flake-registry
  outputs = { self, nixpkgs, flake-utils }:
    with nixpkgs.lib;
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system};
      in {
        packages = genAttrs [ "hyrule" "addict" ] (ppkg:
          (pkgs.hy.withPackages (ppkgs: [ ppkgs.${ppkg} ])).overrideAttrs
          (old: { meta = mergeAttrs old.meta { mainProgram = "hy"; }; }));
      });
}
```

But I think it would be better to put this into `hy.withPackages` eventually.
