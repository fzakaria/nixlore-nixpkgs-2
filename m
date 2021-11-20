From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libSDL2 does not ship SDL2 `.a` files when built
Date: Sat, 20 Nov 2021 13:18:41 +0000
Message-ID: <146759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146759
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that `libSDL2` does not ship `.a` files. Particularly, I am having issues with projects that look for `libSDL2main.a`.

The issue persists even when SDL2 is used with `withStatic = true`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build SDL2 and look in `$out/lib`

### Additional context
This issue has been presented in multiple occasions, e.g. #98242 and #24984

### Notify maintainers
@cpages 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                          130 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.78, NixOS, 21.05.20211115.46251a7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"nixos-21.05.2549.a1007637cea, home-manager-21.05, nixos-unstable-21.11pre304920.dd98b100651"`
 - channels(giulio): `""`
 - nixpkgs: `/nix/store/ql6s3pl8gfv6v1n3ffsww0yspbji5lx3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146759
