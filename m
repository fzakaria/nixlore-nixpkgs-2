From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mplus-outline-fonts is broken
Date: Sat, 02 Apr 2022 21:56:08 +0000
Message-ID: <166974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166974
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Adding `mplus-outline-fonts` to system `fonts.fonts` results in a bad type error:

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add
```
  fonts.fonts = with pkgs; [
    mplus-outline-fonts
  ];
```
to `configuration.nix`
2. build system:
```
$ sudo nixos-rebuild build 
building the system configuration...

error: A definition for option `fonts.fonts.[definition 1-entry 7]' is not of type `path'. Definition values:
       - In `/nix/store/mqkma522w1g3pfk9fr6llyvyg2dalnhv-source/configuration.nix':
           {
             githubRelease = <derivation /nix/store/fhaliawkzgb6r6dmysavhsr4mngx1c10-mplus-outline-fonts-github.drv>;
             osdnRelease = <derivation /nix/store/9lv5h4ss87aqizr9y46f7x2dxvl5q6wp-mplus-outline-fonts-osdn.drv>;
             override = <function, args: {fetchFromGitHub, fetchzip, lib}>;
             overrideDerivation = <function>;
           ...
(use '--show-trace' to show detailed location information)
```
### Expected behavior
A successful build, and addition of mplus-outline-fonts

### Additional context
This has been a recent change, and is occurring two systems which use flakes on an OS level (as well as an erase-your-darlings setup).

### Notify maintainers

@uakci (sorry, but given the recency of the issue, I can't help but wonder if it's tied to https://github.com/NixOS/nixpkgs/pull/151705 ?),
@henrytill

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220330.710fed5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166974
