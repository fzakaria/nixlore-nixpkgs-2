From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sane does not offer a way to add firmware-files
Date: Sun, 07 Feb 2021 22:24:06 +0000
Message-ID: <112337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112337
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When wanting to add a scanner (in my case Fujitsu ScanSnap S1300) often a firmware-file is needed. There is no way to add the firmware files other than creating an overlay. 
On my system:
```nix
nixpkgs.overlays = [
    (self: super: {
      sane-backends = super.sane-backends.override {
        extraFirmware = [{
          src = /etc/nixos/firmware/1300_0C26.nal; name = "1300_0C26.nal"; backend = "epjitsu";
        }];
      };
    })
];
```
results in
```bash
> nixos-rebuild dry-run
building the system configuration...
)these derivations will be built:
  /nix/store/6q4bqrz4xqxzxqwbz33xf9hiiw25szqp-mutter-3.36.5.drv
  /nix/store/85aydm7j0v1ma1yarb8ws2gpksmp9pfc-gnome-shell-3.36.5.drv
  /nix/store/xn2980q9k0kqxp0v9zck8x70a2vcpmb5-gnome-session-3.36.0.drv
  /nix/store/2gyvp7gqzlddpad0vd3nczkw2p2mkkp6-unit-display-manager.service.drv
  /nix/store/b5v5nfjk6mixni657m9wc687gjy6jq19-system-shutdown.drv
  /nix/store/iixp5ilnl7krqxvwvc179avfjb1r4zzn-libreoffice-6.3.5.2.drv
  /nix/store/ra0i8azaxyxdgyw1wcgif3fa7y940axi-libreoffice-6.3.5.2.drv
  /nix/store/f6barx8bxd4jqlmi366id0acdl6hvajg-user-environment.drv
  /nix/store/m87ll914y97y7g7ihwx03grjlrgqawjy-system-units.drv
  /nix/store/r00gyb5pkisja2qlb33lhaa2bv988plg-user-units.drv
  /nix/store/w1nbbkqj38i778x05jj0cwv29ppm2a1z-system-generators.drv
  /nix/store/s8sn4h4jy96c9mcz9qa0fhfcwkmwm6jm-etc.drv
  /nix/store/fim32zgvw3bcz6id2radyi360lazyidk-nixos-system-quaoar-20.09.2947.2b9daa020d4.drv
```

**Metadata**
```
> nix-shell -p nix-info --run "nix-info -m"  
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.94, NixOS, 20.09.2947.2b9daa020d4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112337
