From: "paulvictor" <paulvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to create an output "var"
Date: Fri, 24 Feb 2023 11:54:32 +0000
Message-ID: <218011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218011
X-GitHub-Login: paulvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have been using guix with the following derivation
```
with (import <nixpkgs> {});
stdenv.mkDerivation (
  rec {
    name = "guix-${version}";
    version = "1.4.0";

    src = fetchurl {
      url = "https://ftp.gnu.org/gnu/guix/guix-binary-${version}.${stdenv.targetPlatform.system}.tar.xz";
      sha256 = {
        "x86_64-linux" = "sha256-I2ynycWVix85bCkk/MW8nW/evLG0zzx8bUbUv2YO2ck=";
        "aarch64-linux" = "1khh129kcadz07cb4mam90p50wahp2wqswdc4dhn6narrwv6aks4";
      }."${stdenv.targetPlatform.system}";
    };
    sourceRoot = ".";

    outputs = [ "out" "store" "var" ];
    phases = [ "unpackPhase" "installPhase" ];

    installPhase = ''
      # copy the /gnu/store content
      mkdir -pv $store
      cp -r gnu $store

      # copy /var content
      mkdir -pv $var
      cp -r var $var

      # link guix binaries
      mkdir -p $out/bin
      ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix $out/bin/guix
      ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix-daemon $out/bin/guix-daemon
    '';

    meta = with lib; {
      description = "The GNU Guix package manager";
      homepage = https://www.gnu.org/software/guix/;
      license = licenses.gpl3Plus;
      maintainers = [ maintainers.johnazoidberg ];
      platforms = [ "aarch64-linux" "x86_64-linux" ];
    };

    })

```
It has been working well and looks like it broke recently.
I guess [this specific commit ](https://github.com/NixOS/nixpkgs/commit/01d7f19346bc5de4508244b7b1dd23355d026899) could be the issue, and since there is a `var` which is a output as well as a variable, I am guessing, this could be the issue.
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:

nix-build guix.nix

### Expected behavior
guix derivation builds and result points to the output

### Output
```
this derivation will be built:
  /nix/store/ixdlxvwcjwl0yn29q7fsvkdlg09vhc80-guix-1.4.0.drv
building '/nix/store/ixdlxvwcjwl0yn29q7fsvkdlg09vhc80-guix-1.4.0.drv'...
unpacking sources
unpacking source archive /nix/store/x3dr3qkbsb62svsngdam748apqm0krvx-guix-binary-1.4.0.x86_64-linux.tar.xz
source root is .
installing
mkdir: created directory '/nix/store/qam5mbrnxvxwfvrd728cjb52mqr84dac-guix-1.4.0-store'
mkdir: created directory 'out'
error: builder for '/nix/store/ixdlxvwcjwl0yn29q7fsvkdlg09vhc80-guix-1.4.0.drv' failed to produce output path for output 'var' at '/nix/store/ixdlxvwcjwl0yn29q7fsvkdlg09vhc80-guix-1.4.0.drv.chroot/nix/store/gvydapvfqmvqvmaq0vh41in3il7n23aw-guix-1.4.0-var'
```
### Screenshots
![2023-02-24-171957_4000x2560_scrot](https://user-images.githubusercontent.com/1035114/221172240-601dedd7-c35b-4f77-839a-ba5aa6f99c96.png)

### Additional context
Nixpkgs at 988cc958c57ce4350ec248d2d53087777f9e1949

### Notify maintainers

@JohnAZoidberg @roberth

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.1, NixOS, 23.05 (Stoat), 23.05.20230222.988cc95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218011
