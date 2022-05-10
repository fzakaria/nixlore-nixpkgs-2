From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.video.hidpi.enable fails to set the console font early with systemd stage 1
Date: Tue, 10 May 2022 21:56:14 +0000
Message-ID: <172403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172403
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `hardware.video.hidpi.enable` option, which `nixos-generate-config` enables by default on high-resolution displays like my 4K laptop screen, is supposed to set the console font within the initrd before displaying the LUKS password prompt. However, with `boot.initrd.systemd.enable`, this does not happen until stage 2, so the prompt is tiny.

### Steps To Reproduce
Enable `hardware.video.hidpi.enable = true`, `boot.initrd.systemd.enable = true`, and [LUKS encryption](https://nixos.org/manual/nixos/stable/index.html#sec-luks-file-systems).

### Expected behavior
The console font should be switched before the LUKS password prompt, not after.

### Notify maintainers
@dasJ @Mic92

### Metadata

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.git.804685b6c8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172403
