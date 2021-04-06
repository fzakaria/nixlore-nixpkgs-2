From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: toybox: fetchTarball uses toybox's tar implementation and fails
Date: Tue, 06 Apr 2021 09:01:48 +0000
Message-ID: <118651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118651
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to enter a nix-shell using fetchTarball and having toybox installed, I get the following error:
```
tar: Unknown option 'strip-components' (see "tar --help")
error: program 'tar' failed with exit code 1
```

**To Reproduce**
Create a nix-shell that uses fetchTarball like such:
```nix
let
  unstable = import (fetchTarball https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz) { };
in
  unstable.mkShell {
    buildInputs = with unstable; [ unstable.gcc ];

  }
```
while having toybox available (I had it in home-manager).

**Expected behavior**
The same implementation of tar should be used for fetchTarball, whether I have toybox installed or not.

**Additional context**
The example is just one I drew up real quick, it happens with all the tarballs I try from GitHub.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107, NixOS, 20.09.3732.91b77fe6942 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3732.91b77fe6942"`
 - channels(rendal): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118651
