From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution: Printing to file does not work (to printer neither)
Date: Tue, 06 Jul 2021 16:01:51 +0000
Message-ID: <129456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129456
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In [Evolution] mail client, trying to print to file fails with an error message of the form:
> The printer replied “Error opening file â/home/alexey/Documents/20210706173203_test.pdfâ: No such file or directory”.

[Evolution]: https://wiki.gnome.org/Apps/Evolution

**To Reproduce**
Steps to reproduce the behavior:
1. Try to print a message to a file, observe the error.

**Expected behavior**
Should work.

**Screenshots**
![Print to file failed](https://user-images.githubusercontent.com/712698/124630336-9f9e5280-de82-11eb-8714-9498a97b8936.png)

**Additional context**
Printing to a printer fails too, but with a different and possibly unrelated error message:
> The printer replied “Printer not found”.

![Print to printer failed](https://user-images.githubusercontent.com/712698/124630991-3a972c80-de83-11eb-9790-fb323e7e841f.png)
However, the printer works fine otherwise.

The problem appeared after upgrading NixOS from 20.09 to 21.05.

**Notify maintainers**
@hedning, @dasj19, @maxeaubrey.

**Metadata**
```console
$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45-hardened1, NixOS, 21.05.1268.21b696caf39 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(alexey): `""`
 - channels(root): `"nixos-21.05.1268.21b696caf39"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  evolution
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129456
