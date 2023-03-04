From: "abrightwell" <abrightwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crystal package not building with configured `MACOSX_DEPLOYMENT_TARGET`
Date: Sat, 04 Mar 2023 15:25:43 +0000
Message-ID: <219512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219512
X-GitHub-Login: abrightwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `crystal` package does not seem to be building with `MACOSX_DEPLOYMENT_TARGET` This behavior has been mostly observed in a flake defined devShell.

### Steps To Reproduce
Steps to reproduce the behavior:
1. With the following `flake.nix`:

```
{
  description = "Crystal Dev Shell";

  inputs  = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url     = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    {
      self
    , flake-utils
    , nixpkgs
  }:

  flake-utils.lib.eachDefaultSystem (system:
  let
    pkgs = import nixpkgs { inherit system; };
  in
  {
    devShells.default = pkgs.mkShell {
      nativeBuildInputs = with pkgs; [
        crystal
        pkg-config
      ];
    };
  });
}
```

2. `nix develop -c crystal eval puts 1 + 1`
3. Output should contain a bunch of warnings similar to:

```
ld: warning: object file (L-ibU-nwind5858A-ction.o) was built for newer macOS version (13.0) than being linked (11.0)
``` 

### Expected behavior

Warnings would not occur as `crystal` would have been built with `MACOSX_DEPLOYMENT_TARGET` set to at least `10.11`

https://github.com/NixOS/nixpkgs/blob/710635f625fec5967ec51e865e0e0c3173df324c/pkgs/development/compilers/crystal/default.nix#L167

### Additional context
Add any other context about the problem here.

### Notify maintainers

@david50407 @manveru @peterhoeg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(abrightwell): `"home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/abrightwell/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219512
