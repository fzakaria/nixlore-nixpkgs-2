From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does system.nssModules force nscd?
Date: Mon, 10 Aug 2020 20:07:05 +0000
Message-ID: <95107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95107
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I wanted to update my system, I have avahi-daemon enabled, what means that I have nss_mdns module enabled (and I need it!), however I can't update due to this error:

```
Failed assertions:
- Loading NSS modules from system.nssModules (/nix/store/ryiv1g8q35ymmgjraynj2ayxvvn76j65-systemd-245.6/lib), requires services.nscd.enable being set to true.
```

But I really don't want nscd (and still need nss_mdns!)! Why is it needed for third-party modules while I can use them without nscd on all other distros? :thinking: 

**To Reproduce**
Steps to reproduce the behavior:
1. Have some nss modules enabled
2. Have nscd disabled

**Expected behavior**
Nix can install nss_mdns module or any other nss module without having nscd enabled.

**Notify maintainers**
@florianjacob @flokli

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.12, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/run/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
    - nsswitch
    - avahi-daemon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95107
