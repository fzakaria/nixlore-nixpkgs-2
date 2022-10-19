From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nuget-to-nix: base_addresses[$used_source]: unbound variable
Date: Wed, 19 Oct 2022 01:47:49 +0000
Message-ID: <196676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196676
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm getting an error `/nix/store/jx2hdq8n3fdj0bm58qxgy0psyyl0vd05-nuget-to-nix/bin/nuget-to-nix: line 56: base_addresses[$used_source]: unbound variable
` when trying to generate a lockfile for [fantomas](https://github.com/fsprojects/fantomas).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create this simple `flake.nix` file:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, utils, ... }:
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        packages = {
          fantomas = pkgs.buildDotnetModule rec {
            name = "fantomas";
            version = "5.0.6";

            src = pkgs.fetchFromGitHub {
              owner = "fsprojects";
              repo = "fantomas";
              sha256 = "sha256-b95Yha2VKA2Qr3IGCBc2lMXbQjg+FoFPtPwnGsWrOwA=";
              rev = "v${version}";
            };

            projectFile = "fantomas.sln";
          };
        };
      });
}
```
2. Run `nix build .#fantomas.fetch-deps` to generate the script
3. Run `./result`
4. See the `/nix/store/<hash>-nuget-to-nix/bin/nuget-to-nix: line 56: base_addresses[$used_source]: unbound variable` error

### Expected behavior
Be able to generate the lockfile.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

I guess @corngood was the one to introduce the variable there.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11.20221016.104e808`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/mrpx61vyrmhqhr2ms9svscyc1h523gf1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196676
