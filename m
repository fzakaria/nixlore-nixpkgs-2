From: "c0d33p" <c0d33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yed: cannot build derivation "cannot find zipfile directory"
Date: Sun, 27 Dec 2020 21:27:29 +0000
Message-ID: <107756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107756
X-GitHub-Login: c0d33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After adding the yed to the configuration.nix in:

> environment.systemPackages

I'm receiving this kind of log:
```
trying https://www.yworks.com/resources/yed/demo/yEd-3.20.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   219  100   219    0     0   1037      0 --:--:-- --:--:-- --:--:--  1037
100 29261  100 29261    0     0  88939      0 --:--:-- --:--:-- --:--:-- 88939
unpacking source archive /build/yEd-3.20.zip
[/build/yEd-3.20.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/yEd-3.20.zip or
        /build/yEd-3.20.zip.zip, and cannot find /build/yEd-3.20.zip.ZIP, period.
do not know how to unpack source archive /build/yEd-3.20.zip
builder for '/nix/store/279z8s0p2pcpnq45sg1rrzf2d6s2pxrh-source.drv' failed with exit code 1
cannot build derivation '/nix/store/sy2d5mzvj5lf46kz01bx48c1kmabvis2-yEd-3.20.drv': 1 dependencies couldn't be built
```
I had added the unzip to the packages also the allow unfree licenses is set true.

**To Reproduce**
Steps to reproduce the behavior:
1. add yed to the configuration file:
nixpkgs.config.allowUnfree = true;
  environment.systemPackages = (with pkgs; [ yed ]);
2. nixos-rebuild switch

**Expected behavior**
The yEd program install successfully and is added to the system.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@abbradar

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 20.09.2382.ca119749d86 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2387.0c81b9a4f17"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107756
