From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octave: the build without gui has a desktop icon that doesn't work
Date: Sat, 22 May 2021 03:18:43 +0000
Message-ID: <123959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123959
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

(EDITED)

`octave` (not `octaveFull`) package is not meant to have the GUI, so in that case it would probably be a good idea not to put the desktop icon in that package, because it's desktop file has:

```
Exec=/nix/store/...-octave-6.2.0/bin/octave --gui %f
```

No matter if it's built with or without GUI. This is sort of an upstream bug, but we could handle it ourselves with a conditional `substituteInPlace`. 

**Notify maintainers**
@doronbehar @7c6f434c 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.109, NixOS, 20.09.3774.a6847cb5460 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3774.a6847cb5460, nixpkgs-git"`
 - channels(afontain): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

**Maintainer information:**
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ octave octaveFull ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123959
