From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv fails with main: execvp(*argv, argv): No such file or directory
Date: Fri, 11 Nov 2022 15:54:25 +0000
Message-ID: <200721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200721
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using direnv and `pkgs.buildFHSUserEnv`, it fails with
```
** (process:2145): ERROR **: 15:36:44.639: main: execvp(*argv, argv): No such file or directory
```
I traced the error to chrootenv

### Steps To Reproduce
Run
```
/nix/store/x242zl40s779s96zr02qbidxdyxvqwk0-chrootenv/bin/chrootenv echo
````

### Expected behavior
No error

### Screenshots
```
** (process:2202): ERROR **: 15:38:30.010: main: execvp(*argv, argv): No such file or directory
```
### Additional context
I think this is the code causing this error:
https://github.com/NixOS/nixpkgs/blob/492d2256f4ad1450da8861063e97af2d0c0f94b9/pkgs/build-support/build-fhs-userenv/chrootenv/src/chrootenv.c#L152

I use Nixpkgs unstable commit 72d8853228c9758820c39b8659415b6d89279493
I use this flake.nix with direnv as a test case
```
{
  inputs.nixpkgs.url = "nixpkgs";
  inputs.utils.url = "flake-utils";

  outputs = { self, nixpkgs, utils }:
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        fhs = pkgs.buildFHSUserEnv {
          name = "openwrt-env";
          targetPkgs = pkgs: with pkgs; [
            unzip
          ];
          multiPkgs = null;
          extraOutputsToInstall = [ "dev" ];
          profile = ''
            export hardeningDisable=all
          '';
          runScript = "bash";
        };
      in
      { devShells.default = fhs.env; }
    );
}
```
### Notify maintainers

@yanalunaterra
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 22.11 (Raccoon), 22.11.20221110.72d8853`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200721
