From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sun, 04 Jan 2026 12:19:10 +0000
Message-ID: <205690.c3708037294@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3708037294
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing `nom build .#nixosConfigurations.Sigmachine.config.system.build.toplevel`
with:
- SFrijters branch
  ```nix
  nixpkgs.url = "github:SFrijters/nixpkgs/structuredattrs-prs-stacked";
  ```

- `structuredAttrsByDefault`:

  ```nix
  pkgs = import nixpkgs ({
    inherit system;
    config = {
      allowUnfree = true;
      structuredAttrsByDefault = true;
    };
  });
  ```

```
error: output '/nix/store/xjzf6dn78jk2g4z41y2p80ppbfjp2g44-alsa-firmware-1.2.4-zstd' is not allowed to refer to the following paths:
         /nix/store/xjzf6dn78jk2g4z41y2p80ppbfjp2g44-alsa-firmware-1.2.4-zstd
error: 1 dependencies of derivation '/nix/store/08apjl3zwi6bkx9kbs57vsf7hbn3dwx1-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5brrmys38kpgc5idrv3nikdc4gqina63-nixos-system-Sigmachine-26.05.20251226.9d0bd00.drv' failed to build
```
