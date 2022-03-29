From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos manual (`man configuration.nix`) duplicates option names into descriptions
Date: Tue, 29 Mar 2022 19:53:11 +0000
Message-ID: <166304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166304
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In recent nixos-unstable versions, my manual now has a strange formatting error.  The option name, in bold, is repeated within the text describing the option.  For example, first entry (bold formatting lost):
```
       appstream.enable
           appstream.enableWhether to install files to support the AppStream metadata specification.

           Type: boolean

           Default: true

           Declared by:
               <nixpkgs/nixos/modules/config/appstream.nix>
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout Nixpkgs and go to 'nixos' subdirectory:
```console
$ cd /path/to/nixpkgs/nixos
```
2. Build the manpages:
```console
$ nix-build release.nix -A manpages.x86_64-linux
```
4.  Look at manpage:
```console
$ man ./result/share/man/man5/configuration.nix.5
```
### Expected behavior

The expected text is that the line "appstream.enableWhether" instead start "Whether".

### Additional context

Originally noticed it with home-manager, with report here: https://github.com/nix-community/home-manager/issues/2820 .

### Notify maintainers

@nbp , maybe?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka), 22.05pre364050.a34c788e30f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220328_2d572a2`
 - channels(will): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166304
