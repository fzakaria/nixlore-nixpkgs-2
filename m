From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdeconnect: fatal SSL Error: "The Certificate has expired"
Date: Thu, 29 Jun 2023 21:06:00 +0000
Message-ID: <240606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240606
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using my iPhone and Arch (on i3), kdeconnect worked (though I last tried a few months ago, so this may have changed). Trying on NixOS results in an SSL error. I don't know if this is a NixOS problem, a kdeconnect problem, wayland issue, iOS, or user error; I don't see relevant issues here or on my first look through the KDE bug tracker, but since it worked on arch previously I thought I'd start here. 

The machine in question is NixOS on x86 on sway and an iPhone 13 Pro. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. `sudo systemctl stop firewall`
2. Run the command below and refresh kdeconnect on the iPhone to see the error:
```console
$(nix build --print-out-paths nixpkgs#kdeconnect)/libexec/kdeconnectd
kdeconnect.core: Disconnecting due to fatal SSL Error:  "The certificate has expired"
```
3. The connection fails and disappears from the iphone, no relevant kdeconnect-cli commands work.

### Expected behavior
A clear and concise description of what you expected to happen.

kdeconnectd should run without SSL errors, kdeconect-cli command should succeed.

### Notify maintainers

None listed

@pennae per git blame

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.20230629.d8bb78c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(n8henrie): `""`
 - nixpkgs: `/nix/store/hq5s8rm90w3jgd805059lv2alxmzxbbi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240606
