From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-panel, metacity does not start in GNOME flashback (metacity)
Date: Tue, 15 Nov 2022 07:18:36 +0000
Message-ID: <201293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201293
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please triage https://github.com/NixOS/nixpkgs/issues/207954 instead. I assume this is a duplicate of that one since I don't actually use this and I don't really know what is expected. :bow:

----

### Describe the bug

The panel does not appear.

I don't have useful logs at this point, but this is reproducible for me in VM on both e3c27c892e1a8b9da41fa935f74b8d4f1abb6818 (eval [1782830](https://hydra.nixos.org/eval/1782830), with gnome-flashback 3.45.1) and fc07622617a373a742ed96d4dd536849d4bc1ec6 (current nixos-unstable), but does not happen on e0ed589d7422c1d7a1bdd1e81289e2428c6ec2a3 (eval [1783362](https://hydra.nixos.org/eval/1783362)</small>, which does not include GNOME 43 PR). I have no idea what break this yet.

![](https://user-images.githubusercontent.com/20080233/201829894-50398824-33a8-4379-af8e-71a284e9cdc5.png)

### Steps To Reproduce

To reproduce on nixos-unstable: https://github.com/bobby285271/test-gnome-flashback
```
rm -f nixos.qcow2 && nix run github:bobby285271/test-gnome-flashback
```
- Select the GNOME flashback (metacity) session from the lightdm menu
- Login with username `test` & password `test`
- Run `pgrep -fa metacity`
- Run `pgrep -fa gnome-panel`

### Expected behavior

Panel appears on the desktop, one at the bottom and one at the top.

### Notify maintainers

@NixOS/gnome @chpatrick

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201293
