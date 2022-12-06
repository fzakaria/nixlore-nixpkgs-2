From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: confusing reference to podman-mac-helper
Date: Tue, 06 Dec 2022 22:16:04 +0000
Message-ID: <204874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204874
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
podman suggests you use a non-existant binary.

### Steps To Reproduce
steps to reproduce the behavior:
```console
[user@localhost:~]$ podman init --now
...

The system helper service is not installed; the default Docker API socket
address can't be used by podman. If you would like to install it run the
following commands:

	sudo /nix/store/yplbfq96nwb894s12ghmwjk618f7q92a-podman-4.3.1/bin/podman-mac-helper install
	podman machine stop default; podman machine start default

...
```
### Expected behavior
should we try and patch out [these lines](https://github.com/containers/podman/blob/e4e7e41ce5f87987e70d4ef85c598bcc8fcb07f6/pkg/machine/qemu/machine.go#L1509-11) to prevent new user confusion?

### Additional context
we could also try and include `podman-mac-helper`, but it seems like it would make things worse, and the right solution is a nix-darwin module?

### Notify maintainers
@marsam @adisbladis @saschagrunert @vdemeester @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(user): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/x070biyjfvlvkf7qpypmfspxzy9a3y3n-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204874
