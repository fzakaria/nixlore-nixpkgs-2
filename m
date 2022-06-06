From: "piousdeer" <piousdeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-vpn: split tunneling doesn't work, mullvad-exclude fails with "Cannot set the cgroup", "Permission denied"
Date: Mon, 06 Jun 2022 18:56:43 +0000
Message-ID: <176603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176603
X-GitHub-Login: piousdeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mullvad VPN's split tunneling is supposed let you launch apps and have their traffic bypass the VPN tunnel, but clicking on any app results in a ["Unable to launch selection" message](https://user-images.githubusercontent.com/31318219/172223489-1ec47cb7-ea2c-40e5-bd07-917870a655d4.png). Trying to run e.g. `mullvad-exclude epiphany` as a normal user fails too:
```
Cannot set the cgroup
Caused by: Permission denied (os error 13)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.mullvad-vpn.enable = true;` and install `mullvad-vpn`
2. In the app, go to Settings > Advanced > Split tunneling and try to launch an app
3. Try to use `mullvad-exclude`

### Expected behavior
Split tunneling works as expected via both GUI and CLI.

### Additional context
Running `mullvad-exclude` as root doesn't result in an error and works as expected.

### Notify maintainers
@ymarkus 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.11, NixOS, 22.05 (Quokka), 22.05.379.08950a6e29c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(v): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176603
