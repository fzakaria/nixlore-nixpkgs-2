From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: indilib: ZWO and QHY cameras aren't recognised
Date: Wed, 08 Jun 2022 04:01:03 +0000
Message-ID: <176838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176838
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the indi-3rdparty repo, ZWO and QHY cameras come with firmware and udev rules. 

- [ ] The udev rules in `$indi-full-out/lib/udev/rules.d` don't seem to fire. I assume this is because udev isn't aware of them?
- [ ] QHY firmware needs the `fxload` program, so `fxload` should be added to `indi-firmware.nix`. Further, the udev rules need to be adjusted to patch the hardcoded `/sbin/fxload`.


### Notify maintainers

@hjones2199 @r-ryantm 
### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.538.d9794b04bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - channels(spacekitteh): `"nixpkgs-22.05"`
 - nixpkgs: `/home/spacekitteh/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176838
