From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd confinement for services using systemd.packages (e.g. mpd)
Date: Wed, 02 Feb 2022 02:56:15 +0000
Message-ID: <157787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157787
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to use confinement on packages providing their systemd units with systemd.packages, for example mpd, fails with the following error:
```
system-units> ln: failed to create symbolic link '/nix/store/6wrmqdvjqb0ysh8v9mjvaiydbazzy4fk-system-units/mpd.service': File exists
```
This is because systemd-confinement and mpd both provide a mpd.service file through `systemd.packages`. (mpd got updated that way recently to use upstream's service file)

### Steps To Reproduce
Steps to reproduce the behavior:
1. should probably reproduce with `systemd.services.mpd.confinement.enable = true;` on nixpkgs >= 746e627b4032898290f1b51dccf715d3a819366b (Jan 11)

### Expected behavior
Should work regardless of original service? Or at least try to.

### Additional context
Using upstream service directly is a bit annoying with confinement, as we can't inspect it to check for e.g. ProtectSystem or other incompatible options, but it should be possible to just mash all the files together as overrides.

In `nixos/lib/systemd-lib.nix` for systemd.units units we check if the original unit exists and if so install the unit as foo.d/override.conf, a similar check could be added to install overlapping units from systemd.packages as override as well.
Note care would need to be taken about the override name, because in this case we'd get 2 overrides, so the overrides will also need different names, so this is not trivial.

Alternatively, the confinement code could try to generate the list of bind paths not as a separate unit file but as a list to fill in `systemd.services.<servicename>.serviceConfig.Bind(ReadOnly)Paths` directly; that would avoid one level of collision and solve the issue at hand. there's quite a few readink calls involved so I'm not sure if that's possible however...

### Notify maintainers
@aszlig (for confinement) -- letting you pull in more people if you'd like.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157787
