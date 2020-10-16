From: "jktjkt" <jktjkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv-with-scripts and wrapMpv are confusing
Date: Fri, 16 Oct 2020 23:12:30 +0000
Message-ID: <100771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100771
X-GitHub-Login: jktjkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The [wiki says](https://nixos.wiki/wiki/MPV) that this is how I'm supposed to add scripts to my `mpv` binary:
```nix
{
nixpkgs.overlays = [
  (self: super: {
    mpv = super.mpv-with-scripts.override {
      scripts = [ self.mpvScripts.<your choice> ];
    };
  })
];
}
```
That does not work:

- if I name my derivation `mpv`, then I get a binary `mpv` in my `$PATH`, not a shell script,
- if I name my derivation `mpv-with-scripts`, then I get a wrapper, but that wrapper doesn't wrap any scripts.

If I use an overlay like this:
```nix
self: super:
let
  lib = self.pkgs.lib;
  stdenv = self.pkgs.stdenv;
in rec {
  mpv = super.wrapMpv super.mpv-unwrapped {
    scripts = [
      super.mpvScripts.mpris
    ];
  };
}
```
...I get a infinite recursion. The only way that I was able to come up with (thanks to @lukebfox on IRC) was by naming the package differently, such as:
```nix
self: super:
let
  lib = self.pkgs.lib;
  stdenv = self.pkgs.stdenv;
in rec {
  mpv_jkt = super.wrapMpv super.mpv-unwrapped {
    scripts = [
      super.mpvScripts.mpris
    ];
  };
}
```
Cc: @doronbehar @AndersonTorres because of #88620.
```shell-session
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14, NixOS, 21.03pre246543.24c9b05ac53 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre246543.24c9b05ac53"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100771
