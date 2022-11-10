From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Connect applet does not work at all
Date: Thu, 10 Nov 2022 16:37:33 +0000
Message-ID: <200553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200553
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing KDE Connect and pairing to my device, I've tried adding the applet to my Plasma taskbar. Unfortunately, it fails to work with the following error:

```
file:///nix/store/hvdpywihql9arcycw555ii2mz5r2fbb5-kdeconnect-kde-22.04.1/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:11:1: module "org.kde.kdeconnect" is not installed
```

The KDE Connect application itself works fine, it's just the applet.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `programs.kdeconnect.enable = true;`
2. Pair device
3. Add KDE Connect applet to Plasma taskbar
4. Click icon to open it
5. Click "View Error Details"

### Expected behavior
Applet should work

### Screenshots
![image](https://user-images.githubusercontent.com/1663259/201153397-2e10db1c-6273-45b9-afe4-892abeb57bc1.png)
![image](https://user-images.githubusercontent.com/1663259/201153432-c37905c5-7eda-40c3-98de-6c6dea3d0502.png)

### Additional context
Looks like it's probably a packaging issue of some sort.

### Notify maintainers
@FRidh 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.05 (Quokka), 22.05.4055.fa842715565`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(sven): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200553
