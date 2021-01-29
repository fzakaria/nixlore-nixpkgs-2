From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli package in flake's devShell gives stack overflow
Date: Fri, 29 Jan 2021 10:25:23 +0000
Message-ID: <111139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111139
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I try to run a `flake.nix` file with a simple devShell with the package `azure-cli`.
I get the error: `error: stack overflow (possible infinite recursion)`

This is the flake.nix file I used: 
```nix
{
  description = "A flake example with azure-cli";

  inputs.nixpkgs.url = github:NixOS/nixpkgs/nixos-20.09;

  outputs = { self, nixpkgs }:
    let
      pkgs = import nixpkgs {
      system = "x86_64-linux";
      };
    in
    {
    devShell.x86_64-linux =
      pkgs.mkShell {
        name = "cloud";
        buildInputs = with pkgs; [
          azure-cli
          # terraform
        ];
      };
    };
}
```

**To Reproduce**
Use the following `flake.nix` file with nix develop.
```bash
mkdir /tmp/bug_flake; cd /tmp/bug_flake
curl https://gist.githubusercontent.com/adfaure/af1e9e979a10ea4db44fc05590d17232/raw/fe1c327c7d49231289306c0aa7a8cc68f1dd6e3f/flake.nix > flake.nix
git init; git add flake.nix
nix develop
```

**Expected behavior**
The normal `nix develop` behavior with the package `azure-cli` available.
Instead, I get the following error:

```bash
warning: Git tree '/tmp/bug_flake' is dirty
warning: creating lock file '/tmp/bug_flake/flake.lock'
warning: Git tree '/tmp/bug_flake' is dirty
error: stack overflow (possible infinite recursion)
```

**Additional context**

* If I remove the `azure-cli` package ( and add terraform for instance) it works.

* I am running nixos, with the following lines in my configuration:

```
  nix = {
    package = pkgs.nixFlakes;
    extraOptions = ''
      experimental-features = nix-command flakes
    '';
  };
```

**Metadata**

```bash
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.88, NixOS, 20.09.2555.41dddb12837 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(adfaure): `"nixos-20.09.2750.85abeab48b5, unstable-21.03pre265961.891f607d530"`
 - channels(root): `"nixos-20.09.2555.41dddb12837"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111139
