From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pantheon.wingpanel-applications-menu: switchboard-plugin broken
Date: Sun, 11 Oct 2020 06:27:32 +0000
Message-ID: <100209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100209
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Open `wingpanel-with-indicators` `application-menu` indicator  and see the following in journal
```
switchboard-plu[11921]: Settings schema 'org.freedesktop.ibus.general' is not installed
kernel: traps: switchboard-plu[11921] trap int3 ip:7f214ead73f5 sp:7ffe4d0e0c70 error:0 in libglib-2.0.so.0.6400.5[7f214ea9d000+81000]
systemd[1]: Started Process Core Dump (PID 11926/UID 0).
.wingpanel-wrap[11860]: switchboard-plugin.vala:108: Child process killed by signal 5
systemd-coredump[11927]: Process 11921 (switchboard-plu) of user 1000 dumped core.
```

The error at the top `Settings schema 'org.freedesktop.ibus.general' is not installed` comes from `switchboard-plug-keyboard` now depending on `org.freedesktop.ibus.general` settings schema (provided by ibus). 

This situation is annoyingly complex, because we cannot wrap `ELF`. So what we try to do is create a wrapper with all the transitive dependencies of the plugins and call it day. We used to do patches to hardcode the gsettings, but this was **far** to much work to maintain and could be prone to developer error sometimes.

I'm thinking the easiest solution would be to add all the transitive dependencies of `switchboardPlugs` to `buildInputs`, and then wingpanel's `wrapper.nix` can pick up all the proper dependencies. 

I think the only ideal request I could make to Pantheon upstream is to make use of SearchProviders from GNOME https://developer.gnome.org/SearchProvider/. I believe this basically should be the very thing they want.
They currently have a forked version of synapse's plugins system which IMHO appears to be inferior. 

**To Reproduce**
Steps to reproduce the behavior:
1. Open wingpanel-with-indicators
2. See the switchboard-plugin process get killed

**Expected behavior**
The switchboard-plugin process doesn't die.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.69, NixOS, 21.03.20201009.dirty (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lkwc9mj86kqyhj84k0w2isr4y5blwia3-sn3mpn0r49fz056xajz4hdmsx06snxx6-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pantheon.wingpanel-applications-menu pantheon.wingpanel-with-indicators
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100209
