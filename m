From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epkowa doesn't recognize x770 USB scanner
Date: Sun, 24 May 2020 01:05:59 +0000
Message-ID: <88732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88732
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since upgrading to 20.03, the epkowa sane backend isn't working.

**To Reproduce**
Use `scanimage -L` to check for the presence of the scanner:

```shellsession
$ lsusb
Bus 001 Device 008: ID 04b8:0130 Seiko Epson Corp. GT-X770 [Perfection V500]
$ scanimage -L
$ 
```

**Expected behavior**
```shellsession
$ lsusb
Bus 001 Device 008: ID 04b8:0130 Seiko Epson Corp. GT-X770 [Perfection V500]
$ scanimage -L
device `epkowa:interpreter:001:008' is a Epson Perfection V500 flatbed scanner
$ 
```

**Additional context**
1. I've used `SANE_DEBUG_SANEI_USB=3` to view the list of USB IDs being checked for, and `04b8:0130` isn't included.
2. I can run the `scanimage` from 19.09 successfully like this:
```shellsession
$ . /nix/var/nix/profiles/system-369-link/etc/set-environment
$ /nix/var/nix/profiles/system-369-link/sw/bin/scanimage -L
device `epkowa:interpreter:001:008' is a Epson Perfection V500 flatbed scanner
$ 
```

**Notify maintainers**
@symphorien @dominikh

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1964.a808fe4fcde (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1964.a808fe4fcde"`
 - channels($USER): `"nixpkgs-20.09pre226664.002d38783ab"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: epkowa
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88732
