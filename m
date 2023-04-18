From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rootless podman unable to find OCI runtime
Date: Tue, 18 Apr 2023 12:49:32 +0000
Message-ID: <226849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226849
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently switched from docker to podman, and while it runs just fine as root, I can't run rootlessly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `virtualisation.podman.enable = true`
2. `podman info`
3. `Error: default OCI runtime "crun" not found: invalid argument`

### Expected behavior
It should work.

### Additional context
The wiki doesn't seem to have any special instructions on running podman rootlessly, apart from when using it inside a nix shell. Even then, it doesn't refer to an OCI runtime anywhere. I've also had a look at the podman module, and I didn't find any reference to OCI runtimes.

### Notify maintainers

@adisbladis @saschagrunert @vdemeester @zowoq

### Metadata
```console
 > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230416.f294325`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/s4p87579bdd76ig36jlywil0i8nc0qbd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226849
