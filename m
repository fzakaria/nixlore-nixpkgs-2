From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build iso without substituters because lwfinger/rtlwifi_new is missing
Date: Thu, 13 Aug 2020 10:21:37 +0000
Message-ID: <95324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95324
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If you attempt to build the NixOS iso without any binary caches (i.e. you want to bootstrap NixOS from source), the build will fail with a `404 Not Found` on https://github.com/lwfinger/rtlwifi_new/archive/a108e3de87c2ed30b71c3c4595b79ab7a2f9e348.tar.gz

This is because the repo no longer exists.

**To Reproduce**
Steps to reproduce the behavior:

On a system that does not already have this package installed: pkgs/os-specific/linux/rtlwifi_new/default.nix
```
nix-build --no-substitute "<nixpkgs/nixos>" \
  --arg configuration "<nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>" \
  -A config.system.build.isoImage
```
Eventually, you'll see
```
  trying https://github.com/lwfinger/rtlwifi_new/archive/a108e3de87c2ed30b71c3c4595b79ab7a2f9e348.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download source from any mirror
```
**Expected behavior**
An iso image of NixOS should be built.

**Additional context**
This is an issue for almost no one, as the build is cached, and the builders for the cache probably have the source cached or something. But some people do like the ability to build their OS from source themselves.

EDIT: Looks like the maintainer [expects people to use the driver in the kernel](https://github.com/lwfinger/rtl8723be). That repo used to direct people to the now-missing repo.

**Notify maintainers**
@tvorog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95324
