From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avr-gcc fails to find "-lattiny2313" when "-mmcu=attiny2313" is provided
Date: Fri, 30 Sep 2022 21:47:01 +0000
Message-ID: <193772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193772
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running avr-gcc though `pkgsCross.avr.buildPackages.gcc` and compiling a simple c file with `-mmcu=attiny2313` it will complain "cannot find -lattiny2313: No such file or directory".

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p pkgsCross.avr.buildPackages.gcc`
2. `echo "int main() {}" > main.c`
3. `avr-gcc -mmcu=attiny2313 main.c`

### Expected behavior
avr-gcc should find the correct files, which are located in `/nix/store/blah-avr-libc-avr-2.0.0/avr/lib/avr25/tiny-stack`.  This issue can be hacked around by passing `-B/nix/store/blah-avr-libc-avr-2.0.0/avr/lib/avr25/tiny-stack` as an argument to avr-gcc, but it's not very portable.  Other values for this argument work without issue, for example `-mmcu=at90s2313` works just fine without the additional `-B` hack.

### Screenshots
![image](https://user-images.githubusercontent.com/32751441/193358877-4e5000a1-3361-434a-9d8d-a4d2e4236fb7.png)

### Additional context
discovered while fixing rahix/avr-hal#343

### Notify maintainers

@matthewbauer
@mguentner

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[james@ragnarok:/tmp]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.9, NixOS, 22.05 (Quokka), 22.05.3242.72783a2d0db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(james): `""`
 - channels(root): `"nixos-22.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193772
