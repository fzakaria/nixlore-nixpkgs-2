From: "laanwj" <laanwj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting "documentation.enable = false" doesn't get rid of asciidoctor dependency
Date: Mon, 18 Jan 2021 14:07:07 +0000
Message-ID: <109765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109765
X-GitHub-Login: laanwj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm trying to prune a NixOS install to the absolute minimum. This seems to be a lot. 

**To Reproduce**

I'm on `nixos-20.09.2635`. I've set
```
  environment.systemPackages = with pkgs; [
  ];
  environment.defaultPackages = with pkgs; [
  ];
  documentation.enable = false;
```
There's nothing in the user's or root's environment.
However I still get `python-2.7.18`, ruby, a whole set of fonts and image libraries, through `asciidoc` and `asciidoctor`.

Following the chain:
```
/nix/store/qyywkkys7k9rwh4ik8x1h1bwqihxrixl-asciidoctor-2.0.10.drv
→ /nix/store/47km899r61m816hv8smgma9mpla49yb2-libndctl-69.drv
…
→ /nix/store/7zcs865y50cp0y843n3479lzi7mvihzr-system-units.drv
→ /nix/store/qbc6pxyy0p956ryqwia11443g66s8shy-etc.drv
→ /nix/store/dx3550qrlyqs0rm08yfxsgzcqlcmbhp6-nixos-system-nixos-20.09.2635.f5f66148b28.drv (this is the current system)
```

It looks like `libndctl-69`, the only remaining user of `asciidoctor`, is the culprit here.

I looked at the [package description](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libndctl/default.nix). `asciidoctor` is a fixed dependency, not gated on the documentation setting, there's no way to disable it.

Am I misunderstanding how this should work?

**Expected behavior**

A system with almost nothing in `/nix/store`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109765
