From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doas fails with build when using withPAM=false
Date: Tue, 01 Nov 2022 15:17:23 +0000
Message-ID: <198993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198993
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Building this flake fails for me using `nixos-unstable` (but works using `nixos-22.05`):
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = { self, nixpkgs }:
  let doas = nixpkgs.legacyPackages.x86_64-linux.doas; in
  {
    packages.x86_64-linux.default = doas.override { withPAM = false; };
  };
}
```

### Build log
```
       > gcc -I. -Ilibopenbsd -O2 -Wall -Wextra -D__linux__ -D_DEFAULT_SOURCE -D_GNU_SOURCE  parse.o doas.o env.o libopenbsd/strlcat.o libopenbsd/strlcpy.o libopenbsd/errc.o libopenbsd/verrc.o libopenbsd/progname.o libopenbsd/readpassphrase.o libopenbsd/strtonum.o shadow.o timestamp.o -o doas  -lcrypt
       > /nix/store/i38w7ashc8bvz4zh1i8gzbb3c5z3l71x-binutils-2.39/bin/ld: cannot find -lcrypt: No such file or directory
```

### Notify maintainers

@cole-h @cstrahan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(tal): `""`
 - channels(guest): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198993
