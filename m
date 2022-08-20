From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: scp to non NixOS host not possible
Date: Sat, 20 Aug 2022 11:42:27 +0000
Message-ID: <187589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187589
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm unable to copy a  podman image to a non NixOS host. Even if other host is NixOS it seems to
```console
podman image scp alpine:3.16.2 remote::test
Copying blob 994393dc58e7 done
Copying config 9c6f072447 done
Writing manifest to image destination
Storing signatures
Error: bash: line 1: /nix/store/y4zrkqsxi0x4z6pcyi9g8xidw2b88vf2-podman-4.2.0/bin/podman: No such file or directory
: Process exited with status 127
```
### Steps To Reproduce
Steps to reproduce the behavior:
```console
#on client
podman system connection add remote ssh://user@host
podman pull alpine:3.16.2
podman image scp alpine:3.16.2 remote::test
```
### Expected behavior
Image should be copied to destination without errors.

### Additional Context
`--log-level debug`:
```console
DEBU[0000] Sending as tar file manifest.json
DEBU[0000] Sending as tar file repositories
DEBU[0000] Called save.PersistentPostRunE(/nix/store/y4zrkqsxi0x4z6pcyi9g8xidw2b88vf2-podman-4.2.0/bin/podman --log-level debug save --output /var/tmp/podman1914110599 localhost/aaa/hello-world:1.0)
DEBU[0000] Found SSH_AUTH_SOCK "/run/user/1000/ssh-agent", ssh-agent signer enabled
DEBU[0000] SSH Agent Key SHA256:XinOMWFzZ8YNvmZKqh7zTl+Px8nBytYVXYk0hvmjE9U ssh-ed25519
DEBU[0003] Copied chunk 27136 total: 0 out of 27136 err: <nil>
DEBU[0004] Copied 27136 bytes out of 27136. err: Process exited with status 1 stdout:scp: protocol error: expected control record
. stderr:
Error: bash: line 1: /nix/store/y4zrkqsxi0x4z6pcyi9g8xidw2b88vf2-podman-4.2.0/bin/podman: No such file or directory
: Process exited with status 127
```
### Notify maintainers
@marsam @NixOS/podman

### Metadata
```console
✘ asbachb@nixos-t14s  ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon), 22.11pre400274.6512b21eabb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(asbachb): `""`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187589
