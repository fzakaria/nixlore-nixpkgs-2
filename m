From: "ivanovsaleksejs" <ivanovsaleksejs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixops package fails to install on 21.11
Date: Thu, 09 Dec 2021 11:26:02 +0000
Message-ID: <149836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149836
X-GitHub-Login: ivanovsaleksejs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When upgrading to 21.11 I've got an error which was quite ambiguous: 
`flake8-4.0.1 not supported for interpreter python2.7`
I tried to remove packages one by one and figured out that the error is caused by nixops package. I've replaced nixops with the one from 21.05 tarball and was able to upgrade.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a 21.05 build with nixops installed.
2. Add 21.11 channel and run rebuild.
3. Rebuild fails with the error above.

### Expected behavior
A 21.05 build with nixops installed should be upgradable without any problem.

### Metadata
``` 
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.4438.5854a24cfcc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334139.1bd4bbd49be, nixos-unstable-21.11pre294109.fbfb79400a0"`
 - channels(aleksejs): `"nixos-21.11pre291991.ea7d4aa9b82, nixos-20.03-20.03.3328.6d1a044fc9f, nixos-unstable-21.11pre291991.ea7d4aa9b82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149836
